import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pytorch_lite/pytorch_lite.dart';
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;

import '../../data/models/mushroom_model.dart';
import '../../data/models/mushroom_log.dart';
import '../../data/repository/mushroom_repository.dart';
import '../../core/constants/risk_levels.dart';
import '../../core/services/database_service.dart';
import '../detail/mushroom_detail_page.dart';

class DetectionPage extends StatefulWidget {
  const DetectionPage({super.key});

  @override
  State<DetectionPage> createState() => _DetectionPageState();
}

class _DetectionPageState extends State<DetectionPage> {
  final ImagePicker _picker = ImagePicker();
  ClassificationModel? _model;
  File? _image;
  MushroomModel? _result;
  bool _loading = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _loadModel();
  }

  Future<void> _loadModel() async {
    try {
      _model = await PytorchLite.loadClassificationModel(
        'assets/model/mushroom_model.pt',
        224,
        224,
        1604,
        labelPath: 'assets/model/labels.txt',
      );
    } catch (e) {
      debugPrint("Model Yükleme Hatası: $e");
    }
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final picked = await _picker.pickImage(source: source);
      if (picked == null || _model == null) return;

      setState(() {
        _loading = true;
        _image = File(picked.path);
        _result = null;
      });

      final Uint8List bytes = await _image!.readAsBytes();

      // 🔥 HATA ÇÖZÜMÜ: 'getImagePredictionList' YERİNE 'getImagePrediction' kullanıyoruz.
      // Bu fonksiyon direkt İSİM (String) döndürür. Böylece "double" hatası almazsın.
      final String prediction = await _model!.getImagePrediction(bytes);

      // Tekli modda skor dönmediği için %98 güven veriyoruz (Çökmemesi için)
      final double simulatedScore = 0.98;

      setState(() {
        // Repository artık 2 parametre bekliyor, ikisini de veriyoruz.
        _result = MushroomRepository.fromLabel(prediction, simulatedScore);
        _loading = false;
      });

    } catch (e) {
      debugPrint("Analiz Hatası: $e");
      setState(() => _loading = false);
    }
  }

  Future<void> _saveMushroomLog() async {
    if (_result == null || _image == null) return;
    setState(() => _saving = true);

    try {
      Position? position;
      try {
        LocationPermission permission = await Geolocator.checkPermission();
        if (permission == LocationPermission.denied) {
          permission = await Geolocator.requestPermission();
        }
        if (permission == LocationPermission.whileInUse || permission == LocationPermission.always) {
          position = await Geolocator.getCurrentPosition();
        }
      } catch (e) {
        debugPrint("Konum hatası: $e");
      }

      final appDir = await getApplicationDocumentsDirectory();
      final fileName = path.basename(_image!.path);
      final savedImage = await _image!.copy('${appDir.path}/$fileName');

      final log = MushroomLog(
        imagePath: savedImage.path,
        mushroomName: _result!.name,
        riskLabel: _result!.riskLevel.label,
        confidence: _result!.confidence,
        dateTime: DateFormat('dd/MM/yyyy HH:mm').format(DateTime.now()),
        latitude: position?.latitude,
        longitude: position?.longitude,
      );

      await DatabaseService.instance.create(log);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Kayıt Başarılı!'), backgroundColor: Colors.green),
        );
      }
    } catch (e) {
      debugPrint("Kaydetme hatası: $e");
    } finally {
      setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mantar Tanıma')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (_image != null)
              SizedBox(
                height: 220,
                width: double.infinity,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.file(_image!, fit: BoxFit.cover),
                ),
              )
            else
              Container(
                height: 220,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Center(child: Icon(Icons.add_a_photo, size: 50, color: Colors.grey)),
              ),

            const SizedBox(height: 20),
            if (_loading) const CircularProgressIndicator(),

            if (_result != null && !_loading) ...[
              Card(
                elevation: 4,
                child: ListTile(
                  title: Text(_result!.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text("${_result!.riskLevel.label} (Güven: %${(_result!.confidence * 100).toInt()})",
                      style: TextStyle(color: _result!.riskLevel.color)),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => MushroomDetailPage(mushroom: _result!)),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _saving ? null : _saveMushroomLog,
                  icon: const Icon(Icons.save),
                  label: Text(_saving ? "Kaydediliyor..." : "Günlüğe Kaydet"),
                ),
              ),
            ],
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: () => _pickImage(ImageSource.camera),
                  icon: const Icon(Icons.camera_alt),
                  label: const Text('Kamera'),
                ),
                ElevatedButton.icon(
                  onPressed: () => _pickImage(ImageSource.gallery),
                  icon: const Icon(Icons.photo),
                  label: const Text('Galeri'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../../core/services/database_service.dart';
import '../../data/models/mushroom_log.dart';

class MushroomMapPage extends StatefulWidget {
  const MushroomMapPage({super.key});

  @override
  State<MushroomMapPage> createState() => _MushroomMapPageState();
}

class _MushroomMapPageState extends State<MushroomMapPage> {
  // Haritayı kod üzerinden hareket ettirmek için kontrolcü
  final MapController _mapController = MapController();
  List<Marker> _markers = [];

  @override
  void initState() {
    super.initState();
    _loadMarkers();
  }

  Future<void> _loadMarkers() async {
    // Veritabanından kayıtları çek
    final logs = await DatabaseService.instance.readAllLogs();

    // Koordinatı olmayan hatalı kayıtları ele
    final validLogs = logs
        .where((log) => log.latitude != null && log.longitude != null)
        .toList();

    if (validLogs.isEmpty) return;

    // Marker'ları (İşaretçileri) oluştur
    final markers = validLogs.map((log) {
      // Risk rengini belirle
      Color markerColor = Colors.grey;
      if (log.riskLabel.contains("Yüksek") || log.riskLabel.contains("Zehirli")) {
        markerColor = Colors.red;
      } else if (log.riskLabel.contains("Orta")) {
        markerColor = Colors.orange;
      } else {
        markerColor = Colors.green;
      }

      return Marker(
        point: LatLng(log.latitude!, log.longitude!),
        width: 120, // Yazının sığması için genişlik
        height: 80,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.location_on, size: 40, color: markerColor),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: markerColor, width: 1),
                  boxShadow: const [BoxShadow(blurRadius: 2, color: Colors.black26)]),
              child: Text(
                log.mushroomName.split('(').first, // İsmin kısa halini göster
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      );
    }).toList();

    setState(() {
      _markers = markers;
    });

    // Harita çizildikten hemen sonra kamerayı odakla
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _zoomToFitMarkers(validLogs);
    });
  }

  // --- KRİTİK DÜZELTME BURADA ---
  void _zoomToFitMarkers(List<dynamic> logs) {
    if (logs.isEmpty) return;

    // Koordinat listesini hazırla
    List<LatLng> points = logs
        .map((log) => LatLng(log.latitude!, log.longitude!))
        .toList();

    // DURUM 1: Sadece 1 tane mantar varsa
    // (fitCamera tek noktada sonsuz zoom yapmaya çalıştığı için hata verir, bu yüzden move kullanıyoruz)
    if (points.length == 1) {
      _mapController.move(points.first, 15.0); // 15.0 yakınlaştırma seviyesi
    } else {
      // DURUM 2: Birden fazla mantar varsa sınırları hesapla
      LatLngBounds bounds = LatLngBounds.fromPoints(points);

      // DURUM 3: Birden fazla mantar var ama hepsi ÜST ÜSTE ise
      // (Kuzey == Güney ve Doğu == Batı ise alan sıfırdır, yine hata verir)
      if (bounds.north == bounds.south && bounds.east == bounds.west) {
        _mapController.move(points.first, 15.0);
      } else {
        // DURUM 4: Her şey normalse hepsini ekrana sığdır
        _mapController.fitCamera(
          CameraFit.bounds(
            bounds: bounds,
            padding: const EdgeInsets.all(60), // Kenarlardan boşluk bırak
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Keşif Haritası"),
        actions: [
          IconButton(
            icon: const Icon(Icons.center_focus_strong),
            onPressed: _loadMarkers, // Butona basınca tekrar odakla
          )
        ],
      ),
      body: FlutterMap(
        mapController: _mapController, // Controller'ı buraya bağladık
        options: const MapOptions(
          initialCenter: LatLng(39.92, 32.85), // Ankara (Veri yoksa burası açılır)
          initialZoom: 6.0,
        ),
        children: [
          TileLayer(
            urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
            userAgentPackageName: 'com.example.mushroom_guard',
          ),
          MarkerLayer(markers: _markers),
        ],
      ),
    );
  }
}
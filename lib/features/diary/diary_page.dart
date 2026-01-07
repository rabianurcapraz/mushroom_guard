import 'dart:io';
import 'package:flutter/material.dart';
import '../../core/services/database_service.dart';
import '../../data/models/mushroom_log.dart';

class DiaryPage extends StatefulWidget {
  const DiaryPage({super.key});

  @override
  State<DiaryPage> createState() => _DiaryPageState();
}

class _DiaryPageState extends State<DiaryPage> {
  late Future<List<MushroomLog>> _logsFuture;

  @override
  void initState() {
    super.initState();
    _refreshLogs();
  }

  void _refreshLogs() {
    setState(() {
      _logsFuture = DatabaseService.instance.readAllLogs();
    });
  }

  Future<void> _deleteLog(int id) async {
    await DatabaseService.instance.delete(id);
    _refreshLogs();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Mantar Günlüğü")),
      body: FutureBuilder<List<MushroomLog>>(
        future: _logsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Henüz kaydedilmiş mantar yok."));
          }

          final logs = snapshot.data!;

          return ListView.builder(
            itemCount: logs.length,
            padding: const EdgeInsets.all(12),
            itemBuilder: (context, index) {
              final log = logs[index];
              return Card(
                elevation: 3,
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.file(File(log.imagePath), width: 50, height: 50, fit: BoxFit.cover),
                  ),
                  title: Text(log.mushroomName, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(log.riskLabel, style: TextStyle(color: log.riskLabel.contains("Zehirli") || log.riskLabel.contains("Yüksek") ? Colors.red : Colors.green)),
                      Text(log.dateTime, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                    ],
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.redAccent),
                    onPressed: () => _deleteLog(log.id!),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
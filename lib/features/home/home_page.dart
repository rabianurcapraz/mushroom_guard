import 'package:flutter/material.dart';
import '../detection/detection_page.dart';
import '../map/mushroom_map_page.dart';
import '../diary/diary_page.dart';
import '../encyclopedia/encyclopedia_page.dart';
import '../web/web_browser_page.dart'; // YENİ IMPORT

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Mushroom Guard")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            _menuCard(context, Icons.camera_alt, "Mantar Tanı", Colors.blue, const DetectionPage()),
            _menuCard(context, Icons.book, "Günlüğüm", Colors.orange, const DiaryPage()),
            _menuCard(context, Icons.map, "Harita", Colors.green, const MushroomMapPage()),
            _menuCard(context, Icons.library_books, "Ansiklopedi", Colors.purple, const EncyclopediaPage()),
            // YENİ WEB BUTONU:
            _menuCard(context, Icons.public, "Web Arama", Colors.teal, const WebBrowserPage()),
          ],
        ),
      ),
    );
  }

  Widget _menuCard(BuildContext context, IconData icon, String title, Color color, Widget page) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => page)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(radius: 28, backgroundColor: color.withOpacity(0.2), child: Icon(icon, size: 32, color: color)),
            const SizedBox(height: 12),
            Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../data/models/mushroom_model.dart';
import '../../core/constants/risk_levels.dart';

class MushroomDetailPage extends StatelessWidget {
  final MushroomModel mushroom;

  const MushroomDetailPage({super.key, required this.mushroom});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(mushroom.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // --- PASTA GRAFİĞİ ---
            SizedBox(
              height: 200,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  PieChart(
                    PieChartData(
                      sectionsSpace: 2,
                      centerSpaceRadius: 40,
                      sections: [
                        PieChartSectionData(
                          color: Colors.redAccent,
                          value: mushroom.toxicProbability * 100,
                          title: '%${(mushroom.toxicProbability * 100).toInt()}',
                          radius: 50,
                          titleStyle: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                        PieChartSectionData(
                          color: Colors.green,
                          value: mushroom.edibleProbability * 100,
                          title: '%${(mushroom.edibleProbability * 100).toInt()}',
                          radius: 50,
                          titleStyle: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  const Text("Analiz", style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // --- BİLGİ KARTLARI ---
            _buildInfoCard("Tanım", mushroom.description, Icons.info, Colors.blue),
            const SizedBox(height: 10),

            if (mushroom.riskLevel != RiskLevel.low) ...[
              _buildInfoCard("Toksin", mushroom.toxinType, Icons.science, Colors.purple),
              const SizedBox(height: 10),
              _buildInfoCard("Belirtiler", mushroom.symptoms, Icons.warning_amber_rounded, Colors.orange),
              const SizedBox(height: 10),
              _buildInfoCard("Acil Tedavi", mushroom.treatment, Icons.local_hospital, Colors.red),
            ] else ...[
              _buildInfoCard("Tüketim", "Güvenli kabul edilir ancak iyi pişirilmesi önerilir.", Icons.restaurant, Colors.green),
            ],

            const SizedBox(height: 10),
            _buildInfoCard("Habitat", mushroom.habitat, Icons.landscape, Colors.brown),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(String title, String content, IconData icon, Color color) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(title, style: TextStyle(color: color, fontWeight: FontWeight.bold)),
        subtitle: Text(content),
      ),
    );
  }
}
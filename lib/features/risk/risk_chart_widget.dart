import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../data/models/mushroom_model.dart';

class RiskChartWidget extends StatelessWidget {
  final MushroomModel mushroom;

  const RiskChartWidget({super.key, required this.mushroom});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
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
    );
  }
}
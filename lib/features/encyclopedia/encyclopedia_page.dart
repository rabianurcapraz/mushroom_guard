import 'package:flutter/material.dart';
import '../../data/repository/mushroom_repository.dart';
import '../../core/constants/risk_levels.dart';

class EncyclopediaPage extends StatelessWidget {
  const EncyclopediaPage({super.key});

  // Ansiklopedi Listesi (Model isimleriyle uyumlu)
  final List<String> _speciesList = const [
    "Amanita phalloides (Köygöçüren)",
    "Amanita muscaria (Sinek Mantarı)",
    "Lactarius deliciosus (Kanlıca)",
    "Boletus edulis (Porçini)",
    "Morchella esculenta (Kuzu Göbeği)",
    "Cantharellus cibarius (Sarıkız)",
    "Amanita cesarea (İmparator)",
    "Agaricus bisporus (Kültür)",
    "Agaricus campestris (Çayır)",
    "Coprinus comatus (Mürekkep)",
    "Russula emetica (Kusturan)",
    "Suillus luteus (Kaypak)",
    "Pleurotus ostreatus (İstiridye)",
    "Galerina marginata (Cenaze Çanı)",
    "Ruboboletus satanas (Şeytan)",
    "Omphalotus olearius (Ağulu)"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Mantar Ansiklopedisi")),
      body: ListView.separated(
        itemCount: _speciesList.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final fullName = _speciesList[index];
          // Repository'den doğal risk oranını çekiyoruz
          final model = MushroomRepository.fromLabel(fullName, 1.0);

          return ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            leading: CircleAvatar(
              backgroundColor: model.riskLevel.color.withOpacity(0.15),
              child: Icon(Icons.menu_book, color: model.riskLevel.color),
            ),
            title: Text(fullName, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Row(
              children: [
                Text(
                  model.riskLevel.label,
                  style: TextStyle(color: model.riskLevel.color, fontWeight: FontWeight.bold),
                ),
                const SizedBox(width: 10),
                Text(
                  "Risk: %${(model.toxicProbability * 100).toInt()}",
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          );
        },
      ),
    );
  }
}
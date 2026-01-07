import '../models/mushroom_model.dart';
import '../../core/constants/risk_levels.dart';

class MushroomRepository {
  static MushroomModel fromLabel(String label, double score) {
    final lower = label.toLowerCase();

    // --- TÜRKÇE İSİMLENDİRME & RİSK MOTORU ---

    String turkishName = label; // Varsayılan olarak Latince kalsın
    double toxicProb = 0.55;

    // 💀 1. GRUP: ÖLÜMCÜL (%90+)
    if (lower.contains('phalloides')) {
      turkishName = "Köygöçüren (Ölümcül)";
      toxicProb = 0.99;
    } else if (lower.contains('virosa')) {
      turkishName = "Ölüm Meleği";
      toxicProb = 0.99;
    } else if (lower.contains('galerina')) {
      turkishName = "Cenaze Çanı";
      toxicProb = 0.99;
    } else if (lower.contains('orellanus')) {
      turkishName = "Örümcek Mantarı";
      toxicProb = 0.99;
    }
    // 🤢 2. GRUP: ZEHİRLİ / HALÜSİNOJENİK (%70-%89)
    else if (lower.contains('muscaria')) {
      turkishName = "Sinek Mantarı";
      toxicProb = 0.85;
    } else if (lower.contains('pantherina')) {
      turkishName = "Panter Mantarı";
      toxicProb = 0.85;
    } else if (lower.contains('satanas')) {
      turkishName = "Şeytan Mantarı";
      toxicProb = 0.85;
    } else if (lower.contains('entoloma')) {
      turkishName = "Boğum Mantarı";
      toxicProb = 0.85;
    } else if (lower.contains('olearius')) {
      turkishName = "Ağulu Mantar";
      toxicProb = 0.85;
    }
    // ⚠️ 3. GRUP: DİKKAT / ŞÜPHELİ (%30-%69)
    else if (lower.contains('coprinus')) {
      turkishName = "Mürekkep Mantarı";
      toxicProb = 0.60;
    } else if (lower.contains('russula')) {
      turkishName = "Kusturan Mantar";
      toxicProb = 0.60;
    } else if (lower.contains('gyromitra')) {
      turkishName = "Sahte Kuzu Göbeği";
      toxicProb = 0.60;
    } else if (lower.contains('lepiota')) {
      turkishName = "Pullu Mantar";
      toxicProb = 0.60;
    }
    // 🍳 4. GRUP: KOŞULLU YENİLEBİLİR (%10-%29)
    else if (lower.contains('esculenta')) {
      turkishName = "Kuzu Göbeği (Pişirilmeli)";
      toxicProb = 0.15;
    } else if (lower.contains('ostreatus')) {
      turkishName = "İstiridye Mantarı";
      toxicProb = 0.15;
    } else if (lower.contains('armillaria')) {
      turkishName = "Bal Mantarı";
      toxicProb = 0.15;
    }
    // 🥗 5. GRUP: LEZZETLİ / GÜVENLİ (%0-%9)
    else if (lower.contains('deliciosus')) {
      turkishName = "Kanlıca Mantarı";
      toxicProb = 0.02;
    } else if (lower.contains('edulis')) {
      turkishName = "Porçini / Çörek";
      toxicProb = 0.02;
    } else if (lower.contains('cibarius')) {
      turkishName = "Sarıkız (Kaz Ayağı)";
      toxicProb = 0.02;
    } else if (lower.contains('cesarea')) {
      turkishName = "İmparator Mantarı";
      toxicProb = 0.02;
    } else if (lower.contains('bisporus')) {
      turkishName = "Kültür Mantarı";
      toxicProb = 0.02;
    } else if (lower.contains('campestris')) {
      turkishName = "Çayır Mantarı";
      toxicProb = 0.02;
    } else if (lower.contains('procera')) {
      turkishName = "Şemsiye Mantarı";
      toxicProb = 0.02;
    }

    // Risk Seviyesi Belirleme
    RiskLevel finalRisk;
    if (toxicProb >= 0.70) {
      finalRisk = RiskLevel.high;
    } else if (toxicProb >= 0.30) {
      finalRisk = RiskLevel.medium;
    } else {
      finalRisk = RiskLevel.low;
    }

    // Modeli Oluştururken İsimleri Değiştiriyoruz
    // name: Türkçe İsim
    // scientificName: Latince İsim (label)
    return _buildModel(turkishName, label, toxicProb, finalRisk, score);
  }

  static MushroomModel _buildModel(String trName, String latinName, double toxicProb, RiskLevel risk, double confidence) {
    String desc = "Bu tür hakkında detaylı bilgi ansiklopedide.";
    String toxin = "Bilinmiyor";
    String habitat = "Ormanlık alanlar";

    final lower = latinName.toLowerCase();

    if (lower.contains('phalloides')) {
      desc = "KÖYGÖÇÜREN: Çok zehirlidir. Karaciğeri yok eder.";
      toxin = "Amatoksin";
    } else if (lower.contains('muscaria')) {
      desc = "SİNEK MANTARI: Kırmızı şapkalı, zehirli ve halüsinatiftir.";
      toxin = "İbotenik Asit";
    } else if (lower.contains('deliciosus')) {
      desc = "KANLICA: En lezzetli ve güvenli mantarlardandır.";
      toxin = "Yok";
      habitat = "Çam ormanları";
    }

    return MushroomModel(
      name: trName,             // <-- ARTIK BURASI TÜRKÇE
      scientificName: latinName, // <-- BURASI LATİNCE
      description: desc,
      riskLevel: risk,
      edibleProbability: 1.0 - toxicProb,
      toxicProbability: toxicProb,
      confidence: confidence,
      toxinType: toxin,
      symptoms: risk == RiskLevel.high ? "Ciddi Zehirlenme" : "Hafif Rahatsızlık",
      latency: risk == RiskLevel.high ? "6-24 Saat" : "1-2 Saat",
      treatment: risk == RiskLevel.high ? "ACİL SERVİS" : "Dinlenme",
      habitat: habitat,
    );
  }
}
import 'package:flutter/material.dart';

enum RiskLevel {
  low,
  medium,
  high,
}

// BU KISIM EKSİK OLURSA ANSİKLOPEDİ HATASI ALIRSIN
extension RiskLevelExtension on RiskLevel {
  String get label {
    switch (this) {
      case RiskLevel.low:
        return 'Düşük Risk (Yenilebilir)';
      case RiskLevel.medium:
        return 'Orta Risk (Dikkat Edilmeli)';
      case RiskLevel.high:
        return 'Yüksek Risk (Zehirli/Ölümcül)';
    }
  }

  Color get color {
    switch (this) {
      case RiskLevel.low:
        return Colors.green;
      case RiskLevel.medium:
        return Colors.orange;
      case RiskLevel.high:
        return Colors.red;
    }
  }
}
import '../../core/constants/risk_levels.dart';

class MushroomModel {
  final String name;
  final String scientificName;
  final String description;
  final RiskLevel riskLevel;

  final double edibleProbability;
  final double toxicProbability;
  final double confidence; // Güven Skoru

  final String toxinType;
  final String symptoms;
  final String latency;
  final String treatment;
  final String habitat;

  MushroomModel({
    required this.name,
    required this.scientificName,
    required this.description,
    required this.riskLevel,
    required this.edibleProbability,
    required this.toxicProbability,
    required this.confidence,
    required this.toxinType,
    required this.symptoms,
    required this.latency,
    required this.treatment,
    required this.habitat,
  });
}
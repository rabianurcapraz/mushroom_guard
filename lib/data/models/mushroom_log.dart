class MushroomLog {
  final int? id;
  final String imagePath;
  final String mushroomName;
  final String riskLabel; // "Yüksek Risk", "Yenilebilir" vb.
  final double confidence;
  final String dateTime;
  final double? latitude;
  final double? longitude;

  MushroomLog({
    this.id,
    required this.imagePath,
    required this.mushroomName,
    required this.riskLabel,
    required this.confidence,
    required this.dateTime,
    this.latitude,
    this.longitude,
  });

  // Veritabanına yazmak için Map'e çevir
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'imagePath': imagePath,
      'mushroomName': mushroomName,
      'riskLabel': riskLabel,
      'confidence': confidence,
      'dateTime': dateTime,
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  // Veritabanından okumak için Map'ten çevir
  factory MushroomLog.fromMap(Map<String, dynamic> map) {
    return MushroomLog(
      id: map['id'],
      imagePath: map['imagePath'],
      mushroomName: map['mushroomName'],
      riskLabel: map['riskLabel'],
      confidence: map['confidence'],
      dateTime: map['dateTime'],
      latitude: map['latitude'],
      longitude: map['longitude'],
    );
  }
}
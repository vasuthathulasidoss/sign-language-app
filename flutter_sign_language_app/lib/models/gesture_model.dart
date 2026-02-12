class GestureModel {
  final String id;
  final String nameEn;
  final String nameTa;
  final double confidence;
  final DateTime detectedAt;
  final String modelUsed;

  GestureModel({
    required this.id,
    required this.nameEn,
    required this.nameTa,
    required this.confidence,
    required this.detectedAt,
    required this.modelUsed,
  });

  factory GestureModel.fromJson(Map<String, dynamic> json) {
    return GestureModel(
      id: json['id'] ?? '',
      nameEn: json['nameEn'] ?? '',
      nameTa: json['nameTa'] ?? '',
      confidence: (json['confidence'] as num?)?.toDouble() ?? 0.0,
      detectedAt:
          DateTime.parse(json['detectedAt'] ?? DateTime.now().toString()),
      modelUsed: json['modelUsed'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nameEn': nameEn,
      'nameTa': nameTa,
      'confidence': confidence,
      'detectedAt': detectedAt.toIso8601String(),
      'modelUsed': modelUsed,
    };
  }
}

class TrainedModel {
  final String id;
  final String name;
  final String language;
  final double accuracy;
  final int gesturesCount;
  final String description;
  final String filePath;

  TrainedModel({
    required this.id,
    required this.name,
    required this.language,
    required this.accuracy,
    required this.gesturesCount,
    required this.description,
    required this.filePath,
  });
}

final List<TrainedModel> TRAINED_MODELS = [
  TrainedModel(
    id: 'default',
    name: 'Default Model',
    language: 'English',
    accuracy: 0.80,
    gesturesCount: 30,
    description: 'General gesture recognition (30 gestures)',
    filePath: 'assets/models/default.task',
  ),
  TrainedModel(
    id: 'tamil_basic',
    name: 'Tamil Basic',
    language: 'Tamil',
    accuracy: 0.75,
    gesturesCount: 20,
    description: 'Basic Tamil signs (20 gestures)',
    filePath: 'assets/models/tamil_basic.task',
  ),
  TrainedModel(
    id: 'tamil_intermediate',
    name: 'Tamil Intermediate',
    language: 'Tamil',
    accuracy: 0.85,
    gesturesCount: 50,
    description: 'Intermediate Tamil signs (50 gestures)',
    filePath: 'assets/models/tamil_intermediate.task',
  ),
  TrainedModel(
    id: 'tamil_advanced',
    name: 'Tamil Advanced',
    language: 'Tamil',
    accuracy: 0.92,
    gesturesCount: 100,
    description: 'Advanced Tamil signs (100+ gestures)',
    filePath: 'assets/models/tamil_advanced.task',
  ),
  TrainedModel(
    id: 'mixed_bilingual',
    name: 'Bilingual Mixed',
    language: 'English & Tamil',
    accuracy: 0.88,
    gesturesCount: 80,
    description: 'Mixed English & Tamil (80 gestures)',
    filePath: 'assets/models/mixed_bilingual.task',
  ),
];

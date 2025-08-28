class SymptomModel {
  final String userMessage;
  final String aiResponse;
  final String model;
  final String source;
  final DateTime timestamp;

  SymptomModel({
    required this.userMessage,
    required this.aiResponse,
    required this.model,
    required this.source,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() {
    return {
      'user_message': userMessage,
      'ai_response': aiResponse,
      'model': model,
      'source': source,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  factory SymptomModel.fromMap(Map<String, dynamic> map) {
    return SymptomModel(
      userMessage: map['user_message'] ?? '',
      aiResponse: map['ai_response'] ?? '',
      model: map['model'] ?? '',
      source: map['source'] ?? '',
      timestamp: map['timestamp'] != null
          ? DateTime.parse(map['timestamp'])
          : DateTime.now(),
    );
  }
}

class SymptomResponse {
  final SymptomModel data;

  SymptomResponse({
    required this.data,
  });

  factory SymptomResponse.fromMap(Map<String, dynamic> map) {
    return SymptomResponse(
      data: SymptomModel.fromMap(map['data'] ?? {}),
    );
  }
}

class DecisionResult {
  final List<String> pros;
  final List<String> cons;
  final List<String> comparison;
  final SwotData swot;
  final String recommendation;
  final int confidence;

  DecisionResult({
    required this.pros,
    required this.cons,
    required this.comparison,
    required this.swot,
    required this.recommendation,
    required this.confidence,
  });

  factory DecisionResult.fromJson(Map<String, dynamic> json) {
    return DecisionResult(
      pros: List<String>.from(json['pros'] ?? []),
      cons: List<String>.from(json['cons'] ?? []),
      comparison: List<String>.from(json['comparison'] ?? []),
      swot: SwotData.fromJson(json['swot'] ?? {}),
      recommendation: json['recommendation'] ?? 'No recommendation provided',
      confidence: json['confidence'] ?? 0,
    );
  }
}

class SwotData {
  final List<String> strengths;
  final List<String> weaknesses;
  final List<String> opportunities;
  final List<String> threats;

  SwotData({
    required this.strengths,
    required this.weaknesses,
    required this.opportunities,
    required this.threats,
  });

  factory SwotData.fromJson(Map<String, dynamic> json) {
    return SwotData(
      strengths: List<String>.from(json['strengths'] ?? []),
      weaknesses: List<String>.from(json['weaknesses'] ?? []),
      opportunities: List<String>.from(json['opportunities'] ?? []),
      threats: List<String>.from(json['threats'] ?? []),
    );
  }
}
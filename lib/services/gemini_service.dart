import 'dart:convert';
import 'package:google_generative_ai/google_generative_ai.dart';
import '../models/decision_model.dart';

class GeminiService {
  // Replace with your actual API Key or pass it via constructor
  static const String _apiKey = '';
  final GenerativeModel _model;

  GeminiService()
      : _model = GenerativeModel(
          model: 'gemini-2.5-flash',
          apiKey: _apiKey,
        );

  /// Sends a decision prompt to Gemini and parses the JSON response.
  Future<DecisionResult> analyzeDecision(String prompt) async {
    final fullPrompt = '''
Analyze the following decision: "$prompt".
Provide a detailed analysis in JSON format exactly like this:
{
  "pros": ["list item"],
  "cons": ["list item"],
  "comparison": ["key comparison points"],
  "swot": {
    "strengths": [],
    "weaknesses": [],
    "opportunities": [],
    "threats": []
  },
  "recommendation": "your clear advice",
  "confidence": 85
}
Return ONLY the raw JSON.
''';

    try {
      final content = [Content.text(fullPrompt)];
      final response = await _model.generateContent(content);
      
      final text = response.text;
      if (text == null) throw Exception('Empty response from AI');

      // Sanitizing response in case AI includes markdown code blocks
      final sanitizedJson = text.replaceAll('```json', '').replaceAll('```', '').trim();
      final Map<String, dynamic> decoded = jsonDecode(sanitizedJson);
      return DecisionResult.fromJson(decoded);
    } catch (e) {
      throw Exception('Failed to analyze decision: $e');
    }
  }
}
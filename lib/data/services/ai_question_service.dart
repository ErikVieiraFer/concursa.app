import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:uuid/uuid.dart';
import '../../core/errors/failures.dart';
import '../../domain/entities/question_entity.dart';

/// Serviço de geração de questões via Google Gemini API
/// Chave fica no .env — nunca hardcoded
class AIQuestionService {
  static const _model = 'gemini-2.0-flash';
  final _uuid = const Uuid();

  String get _apiKey => dotenv.env['GEMINI_API_KEY'] ?? '';

  Uri get _uri => Uri.parse(
        'https://generativelanguage.googleapis.com/v1beta/models/$_model:generateContent?key=$_apiKey',
      );

  Future<List<QuestionEntity>> generateQuestions({
    required String subjectId,
    required String subjectName,
    int count = 5,
  }) async {
    if (_apiKey.isEmpty) {
      throw const AIGenerationFailure(
          'GEMINI_API_KEY não configurada no arquivo .env');
    }

    final prompt = '''
Você é professor especialista em concursos públicos brasileiros.
Gere $count questões de múltipla escolha sobre "$subjectName" para o concurso MP-ES 2026, cargo Agente de Apoio Administrativo, banca FGV. Nível intermediário-avançado.

Retorne SOMENTE JSON válido, sem texto extra, sem markdown, sem bloco de código:
[{"q":"enunciado completo","opts":["opção A","opção B","opção C","opção D","opção E"],"correct":0,"exp":"explicação detalhada"}]

Regras obrigatórias:
- "correct" = índice 0-4 (A=0, B=1, C=2, D=3, E=4)
- NÃO inclua "A)" nas opts — apenas o texto da opção
- Explicação deve mencionar o fundamento legal ou teórico quando relevante
- Questões devem ser diferentes das anteriores
''';

    try {
      final response = await http.post(
        _uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'contents': [
            {
              'parts': [
                {'text': prompt}
              ]
            }
          ],
          'generationConfig': {
            'temperature': 0.7,
            'maxOutputTokens': 2048,
          },
        }),
      );

      if (response.statusCode != 200) {
        throw AIGenerationFailure(
            'Erro Gemini ${response.statusCode}: ${response.body}');
      }

      final data = jsonDecode(response.body) as Map<String, dynamic>;
      final text = (data['candidates'] as List).first['content']['parts']
          .first['text'] as String;

      // Remove possíveis blocos markdown que o Gemini às vezes inclui
      final clean = text
          .replaceAll(RegExp(r'```(?:json)?'), '')
          .replaceAll('```', '')
          .trim();

      final list = jsonDecode(clean) as List;

      return list.map((item) {
        final m = item as Map<String, dynamic>;
        return QuestionEntity(
          id: 'ai_${_uuid.v4()}',
          subjectId: subjectId,
          source: 'ai',
          question: m['q'] as String,
          options: List<String>.from(m['opts'] as List),
          correct: (m['correct'] as num).toInt(),
          explanation: m['exp'] as String,
        );
      }).toList();
    } on AIGenerationFailure {
      rethrow;
    } catch (e) {
      throw AIGenerationFailure('Erro ao gerar questões: $e');
    }
  }
}

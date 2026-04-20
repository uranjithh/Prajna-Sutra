import 'dart:convert';
import 'package:http/http.dart' as http;

class ClaudeService {
  static const _model = 'claude-sonnet-4-20250514';
  static const _url = 'https://api.anthropic.com/v1/messages';
  // Add your Claude API key here
  static const _apiKey = 'YOUR_CLAUDE_API_KEY';

  static Future<String> call({
    required String system,
    required String prompt,
    int maxTokens = 300,
  }) async {
    final response = await http.post(
      Uri.parse(_url),
      headers: {
        'Content-Type': 'application/json',
        'x-api-key': _apiKey,
        'anthropic-version': '2023-06-01',
      },
      body: jsonEncode({
        'model': _model,
        'max_tokens': maxTokens,
        'system': system,
        'messages': [
          {'role': 'user', 'content': prompt}
        ],
      }),
    );

    if (response.statusCode != 200) {
      throw Exception('Claude API error: ${response.statusCode}');
    }

    final data = jsonDecode(response.body);
    return data['content'][0]['text'] as String;
  }

  static Future<String> summarise(String content) async {
    return call(
      system: 'Summarise the article in exactly 3 short lines. Max 15 words per line. Plain English. No bullets. Just 3 lines.',
      prompt: content,
      maxTokens: 150,
    );
  }

  static Future<String> explainWord(String word) async {
    return call(
      system: 'Explain the term in 2 simple sentences. Max 35 words. Plain English only.',
      prompt: 'Explain: $word',
      maxTokens: 100,
    );
  }
}

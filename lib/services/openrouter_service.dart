import 'dart:convert';
import 'package:http/http.dart' as http;

class OpenRouterService {
  final String apiKey;
  final String baseUrl = 'https://openrouter.ai/api/v1';

  OpenRouterService({required this.apiKey});

  Future<String> getChatCompletion(List<Map<String, String>> messages, {String model = 'openai/gpt-3.5-turbo'}) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/chat/completions'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $apiKey',
          'HTTP-Referer': 'https://github.com/manus-ai/flutter-ai-mcp-agent', // Optional
          'X-Title': 'Flutter AI MCP Agent', // Optional
        },
        body: jsonEncode({
          'model': model,
          'messages': messages,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['choices'][0]['message']['content'];
      } else {
        throw Exception('Failed to get completion: ${response.body}');
      }
    } catch (e) {
      return 'Error: $e';
    }
  }
}

import 'dart:convert';
import 'package:http/http.dart' as http;

class McpService {
  // Zapier NLA (Natural Language Actions) is often used as the MCP bridge for Zapier
  final String zapierApiKey;

  McpService({required this.zapierApiKey});

  /// Lists available actions from Zapier
  Future<List<dynamic>> listActions() async {
    final response = await http.get(
      Uri.parse('https://nla.zapier.com/api/v1/exposed/'),
      headers: {
        'Authorization': 'Bearer $zapierApiKey',
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['results'];
    } else {
      throw Exception('Failed to list Zapier actions');
    }
  }

  /// Executes a Zapier action
  Future<Map<String, dynamic>> executeAction(String actionId, String instructions) async {
    final response = await http.post(
      Uri.parse('https://nla.zapier.com/api/v1/exposed/$actionId/execute/'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $zapierApiKey',
      },
      body: jsonEncode({
        'instructions': instructions,
      }),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to execute Zapier action: ${response.body}');
    }
  }
}

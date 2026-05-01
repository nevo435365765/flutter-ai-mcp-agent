import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../services/openrouter_service.dart';
import '../services/mcp_service.dart';

class ChatScreen extends StatefulWidget {
  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, String>> _messages = [];
  late OpenRouterService _openRouterService;
  late McpService _mcpService;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _openRouterService = OpenRouterService(
        apiKey: dotenv.env['OPENROUTER_API_KEY'] ?? 'YOUR_OPENROUTER_API_KEY_NOT_SET');
    _mcpService = McpService(
        zapierApiKey: dotenv.env['ZAPIER_NLA_API_KEY'] ?? 'YOUR_ZAPIER_NLA_API_KEY_NOT_SET');
  }

  void _sendMessage() async {
    if (_controller.text.isEmpty) return;

    setState(() {
      _messages.add({'role': 'user', 'content': _controller.text});
      _isLoading = true;
    });

    String userText = _controller.text;
    _controller.clear();

    // Example of how to use OpenRouter
    final openRouterResponse = await _openRouterService.getChatCompletion(_messages);

    // Example of how to use Zapier MCP (NLA)
    // You would typically parse the user's intent and decide whether to call MCP
    // For demonstration, let's assume a specific keyword triggers a Zapier action
    if (userText.toLowerCase().contains('list my zaps')) {
      try {
        final actions = await _mcpService.listActions();
        setState(() {
          _messages.add({'role': 'assistant', 'content': 'Available Zapier actions: ${actions.map((e) => e['description']).join(', ')}'});
        });
      } catch (e) {
        setState(() {
          _messages.add({'role': 'assistant', 'content': 'Error listing Zapier actions: $e'});
        });
      }
    } else {
      setState(() {
        _messages.add({'role': 'assistant', 'content': openRouterResponse});
      });
    }

    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('AI Agent (OpenRouter + MCP)')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                return ListTile(
                  title: Text(msg['role'] == 'user' ? 'You' : 'AI'),
                  subtitle: Text(msg['content']!),
                  tileColor: msg['role'] == 'user' ? Colors.blue[50] : Colors.grey[100],
                );
              },
            ),
          ),
          if (_isLoading) LinearProgressIndicator(),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(hintText: 'Enter message...'),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.send),
                  onPressed: _sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

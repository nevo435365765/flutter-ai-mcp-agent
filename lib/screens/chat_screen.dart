import 'package:flutter/material.dart';
import '../services/openrouter_service.dart';

class ChatScreen extends StatefulWidget {
  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, String>> _messages = [];
  late OpenRouterService _openRouterService;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    // In a real app, you'd get this from an environment variable or secure storage
    _openRouterService = OpenRouterService(apiKey: 'YOUR_OPENROUTER_API_KEY');
  }

  void _sendMessage() async {
    if (_controller.text.isEmpty) return;

    setState(() {
      _messages.add({'role': 'user', 'content': _controller.text});
      _isLoading = true;
    });

    String userText = _controller.text;
    _controller.clear();

    final response = await _openRouterService.getChatCompletion(_messages);

    setState(() {
      _messages.add({'role': 'assistant', 'content': response});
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

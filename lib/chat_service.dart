import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

// Data model for a single message
class ChatMessage {
  final String content;
  final bool isUser;

  ChatMessage({required this.content, required this.isUser});
}

class ChatService {
  final String? _apiKey = dotenv.env['OPENAI_API_KEY'];
  static const String _apiUrl =
      'https://api.openai.com/v1/chat/completions';

  Future<String> getResponse(List<ChatMessage> history) async {
    if (_apiKey == null) {
      return "API key not found. Please check your .env file.";
    }

    // System prompt to set the character's persona
    final systemPrompt = {
      "role": "system",
      "content": "You are Cleopatra, a friendly and helpful café worker. "
          "You are engaging in a roleplay scenario to help a user practice ordering in English. "
          "Keep your responses concise and in character."
    };

    // Convert ChatMessage history to the format OpenAI API expects
    final messages = history
        .map((msg) => {
              "role": msg.isUser ? "user" : "assistant",
              "content": msg.content,
            })
        .toList();

    try {
      final response = await http.post(
        Uri.parse(_apiUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_apiKey',
        },
        body: jsonEncode({
          'model': 'gpt-3.5-turbo', // Or 'gpt-4' if you have access
          'messages': [systemPrompt, ...messages],
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(utf8.decode(response.bodyBytes));
        return data['choices'][0]['message']['content'].trim();
      } else {
        final error = jsonDecode(response.body);
        return "Error: ${error['error']['message']}";
      }
    } catch (e) {
      return "Error: Failed to connect to the service.";
    }
  }
}
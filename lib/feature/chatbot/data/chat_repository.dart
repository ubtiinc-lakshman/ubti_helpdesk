import 'package:uuid/uuid.dart';

import '../../../core/network/api_client.dart';
import '../../../core/network/gemini_api_client.dart';
import '../domain/message.dart';

class ChatRepository {
  final ApiClient apiClient;
  final GeminiApiClient geminiApiClient;
  final _uuid = const Uuid();

  ChatRepository({required this.apiClient, required this.geminiApiClient});

  /// Sends a prompt and (optionally) includes history in the request.
  Future<Message> sendMessage(String prompt, {List<Message>? history}) async {
    final messages = <Map<String, String>>[];

    // system prompt to set assistant behavior
    messages.add({
      'role': 'system',
      'content':
          'You are an AI assistant for an internal helpdesk. Be concise and helpful.'
    });

    // attach history if available
    if (history != null && history.isNotEmpty) {
      for (var m in history) {
        messages.add({
          'role': m.role == Role.user ? 'user' : 'assistant',
          'content': m.content
        });
      }
    }

    // add current user prompt
    messages.add({'role': 'user', 'content': prompt});

    final response = await apiClient.createChatCompletion(messages: messages);

    // parse response according to standard chat completion format
    final choices = response['choices'] as List<dynamic>?;
    String content = '';
    if (choices != null && choices.isNotEmpty) {
      final message = choices[0]['message'] as Map<String, dynamic>?;
      content = message != null ? (message['content'] as String? ?? '') : '';
    }

    final assistantMessage = Message(
      id: _uuid.v4(),
      role: Role.assistant,
      content: content,
      timestamp: DateTime.now(),
    );

    return assistantMessage;
  }

  Future<String> sendGeminiMessage(String prompt) async {
    return await geminiApiClient.sendMessage(prompt);
  }
}

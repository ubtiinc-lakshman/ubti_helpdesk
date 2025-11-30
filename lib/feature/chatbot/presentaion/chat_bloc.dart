import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../services/azure_ticket_service.dart';
import '../data/chat_repository.dart';
import '../domain/message.dart';
import 'chat_event.dart';
import 'chat_state.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final ChatRepository chatRepository;
  final AzureBoardService ticketService;
  final List<Message> _messages = [];

  ChatBloc({required this.chatRepository, required this.ticketService})
      : super(ChatInitial()) {
    on<LoadHistoryEvent>(_onLoadHistory);
    on<SendMessageEvent>(_onSendMessage);
  }

  void _onLoadHistory(LoadHistoryEvent event, Emitter<ChatState> emit) {
    emit(ChatLoaded(messages: List.from(_messages)));
  }

  /*Future<void> _onSendMessage(
      SendMessageEvent event,
      Emitter<ChatState> emit,
      ) async {
    final text = event.text.trim();
    if (text.isEmpty) return;

    // Always show user message immediately
    final userMessage = Message(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      role: Role.user,
      content: text,
      timestamp: DateTime.now(),
    );
    _messages.add(userMessage);
    emit(ChatLoaded(messages: List.from(_messages)));

    final lower = text.toLowerCase();

    // -----------------------------------------------------
    // CREATE TICKET
    // -----------------------------------------------------
    if (lower.startsWith("create a ticket")) {
      try {
        final type = _extractField(text, "type") ?? "Issue";
        final title = _extractField(text, "title");
        final description = _extractField(text, "description") ?? "";

        if (title == null || title.isEmpty) {
          return _sendAssistant(
            emit,
            "⚠️ Missing **title**. Example:\n`create a ticket title: Login crash type: Bug`",
          );
        }

        await ticketService.createWorkItem(
          type: type,
          title: title,
          description: description,
        );

        return _sendAssistant(
          emit,
          "🎉 Ticket created successfully!\n\n"
              "**Title:** $title\n"
              "**Type:** $type\n"
              "**Description:** $description",
        );
      } catch (e) {
        return _sendAssistant(
          emit,
          "❌ Ticket creation failed.\nError: $e",
        );
      }
    }

    // -----------------------------------------------------
    // GET ALL TICKETS
    // -----------------------------------------------------
    if (lower.contains("get all tickets") ||
        lower.contains("list tickets") ||
        lower.contains("show my tickets")) {
      try {
        final items = await ticketService.getWorkItems();

        if (items.isEmpty) {
          return _sendAssistant(emit, "📭 No tickets found in Azure Boards.");
        }

        final buffer = StringBuffer("📋 **Your Tickets**\n\n");

        for (var i in items) {
          buffer.writeln(
              "🆔 ${i['id']} — ${i['fields']['System.Title']} (${i['fields']['System.State']})");
        }

        return _sendAssistant(emit, buffer.toString());
      } catch (e) {
        return _sendAssistant(emit, "❌ Could not fetch tickets.\nError: $e");
      }
    }

    // -----------------------------------------------------
    // GET SINGLE TICKET BY ID
    // -----------------------------------------------------
    if (lower.startsWith("get ticket") || lower.startsWith("show ticket")) {
      final id = int.tryParse(lower.replaceAll(RegExp(r'[^0-9]'), ""));
      if (id == null) {
        return _sendAssistant(emit, "⚠️ Please specify a valid ticket ID.");
      }

      try {
        final item = await ticketService.getWorkItem(id);

        return _sendAssistant(
          emit,
          "📄 **Ticket #$id**\n"
              "Title: ${item['fields']['System.Title']}\n"
              "State: ${item['fields']['System.State']}\n"
              "Type: ${item['fields']['System.WorkItemType']}\n"
              "Description: ${item['fields']['System.Description'] ?? 'No description'}",
        );
      } catch (e) {
        return _sendAssistant(emit, "❌ Ticket not found.\nError: $e");
      }
    }

    // -----------------------------------------------------
    // UPDATE TICKET
    // -----------------------------------------------------
    if (lower.startsWith("update ticket")) {
      final id = int.tryParse(lower.replaceAll(RegExp(r'[^0-9]'), ""));

      if (id == null) {
        return _sendAssistant(emit, "⚠️ Provide ticket ID.\nExample: `update ticket 12 title: Fix UI`");
      }

      final newTitle = _extractField(text, "title");
      final newDescription = _extractField(text, "description");
      final newState = _extractField(text, "state");

      if (newTitle == null && newDescription == null && newState == null) {
        return _sendAssistant(
          emit,
          "⚠️ Nothing to update. Add at least one field:\n"
              "`update ticket 12 title: Fix UI state: Active`",
        );
      }

      try {
        await ticketService.updateWorkItem(
          id: id,
          title: newTitle,
          description: newDescription,
          state: newState,
        );

        return _sendAssistant(
          emit,
          "✅ Ticket #$id updated successfully.",
        );
      } catch (e) {
        return _sendAssistant(emit, "❌ Failed to update ticket.\nError: $e");
      }
    }

    // -----------------------------------------------------
    // DELETE TICKET
    // -----------------------------------------------------
    if (lower.startsWith("delete ticket") || lower.startsWith("remove ticket")) {
      final id = int.tryParse(lower.replaceAll(RegExp(r'[^0-9]'), ""));

      if (id == null) {
        return _sendAssistant(emit, "⚠️ Provide a valid ticket ID.");
      }

      try {
        await ticketService.deleteWorkItem(id);
        return _sendAssistant(emit, "🗑️ Ticket #$id deleted successfully.");
      } catch (e) {
        return _sendAssistant(emit, "❌ Failed to delete ticket.\nError: $e");
      }
    }

    // -----------------------------------------------------
    // DEFAULT → GEMINI AI CHAT
    // -----------------------------------------------------
    emit(ChatLoading());
    try {
      final result = await chatRepository.sendGeminiMessage(text);
      _sendAssistant(emit, result);
    } catch (e) {
      emit(ChatError(e.toString()));
    }
  }

  String? _extractField(String text, String field) {
    final regex = RegExp(
      "$field[:=]\\s*(.*?)(?=\\s+[a-zA-Z]+[:=]|\\s*\$)",
      caseSensitive: false,
    );
    final match = regex.firstMatch(text);
    return match != null ? match.group(1)?.trim() : null;
  }

  void _sendAssistant(Emitter<ChatState> emit, String text) {
    final assistantMsg = Message(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      role: Role.assistant,
      content: text,
      timestamp: DateTime.now(),
    );
    _messages.add(assistantMsg);
    emit(ChatLoaded(messages: List.from(_messages)));
  }*/

  Future<void> _onSendMessage(
    SendMessageEvent event,
    Emitter<ChatState> emit,
  ) async {
    final text = event.text.trim();
    if (text.isEmpty) return;

    _addUserMessage(text, emit);

    // Detect commands (all separate functions)

    if (text.toLowerCase().startsWith("azure help")) {
      return await _handleHelpContent(text, emit);
    }

    if (text.toLowerCase().startsWith("create a ticket")) {
      return await _handleCreateTicket(text, emit);
    }

    if (text.toLowerCase().startsWith("get ticket")) {
      return await _handleGetTicket(text, emit);
    }

    if (text.toLowerCase().startsWith("get all tickets")) {
      return await _handleGetAllTickets(emit);
    }

    if (text.toLowerCase().startsWith("update ticket")) {
      return await _handleUpdateTicket(text, emit);
    }

    if (text.toLowerCase().startsWith("delete ticket")) {
      return await _handleDeleteTicket(text, emit);
    }

    // Normal AI Chat message
    await _handleAiChat(text, emit);
  }

  Future<void> _handleHelpContent(String text, Emitter<ChatState> emit) async {
    try {
      return _sendAssistant(
        emit,
        "**Example:**\n"
        "create a ticket title: Login error type: Issue description: Not loading\n"
        "update ticket 33 title: Fix homepage\n"
        "delete ticket 2\n"
        "get ticket 88",
      );
    } catch (e) {
      _sendAssistant(emit, "❌ Failed: ${e.toString()}");
    }
  }

  Future<void> _handleCreateTicket(String text, Emitter<ChatState> emit) async {
    try {
      final type = _extractField(text, "type") ?? "Issue";
      final title = _extractField(text, "title");
      final description = _extractField(text, "description") ?? "";

      if (title == null || title.isEmpty) {
        return _sendAssistant(
          emit,
          "⚠️ Please include a title.\nExample:\n`create a ticket title: Login crashed type: Issue and add description: Description of ticket`",
        );
      }

      var response = await ticketService.createWorkItem(
        type: type,
        title: title,
        description: description,
      );

      debugPrint("_handleCreateTicket: ${response.toString()}");
      return _sendAssistant(
        emit,
        "🎉 Ticket created!: Ticket number - ${response.id}\n\n"
        "**Title:** $title\n"
        "**Type:** $type\n"
        "**Description:** $description\n"
        "**Link:** ${response.url}\n",
      );
    } catch (e) {
      _sendAssistant(emit, "❌ Failed: ${e.toString()}");
    }
  }

  Future<void> _handleGetTicket(String text, Emitter<ChatState> emit) async {
    try {
      final idString = _extractField(text, "id");
      if (idString == null) {
        return _sendAssistant(emit,
            "⚠️ Please specify ticket ID.\nExample:\n`get ticket id: 101`");
      }

      final id = int.tryParse(idString);
      if (id == null) {
        return _sendAssistant(emit, "⚠️ Invalid ID format.");
      }

      final item = await ticketService.getWorkItem(id);

      _sendAssistant(
        emit,
        "📄 Ticket Details:\n\n"
        "**ID:** ${item.id}\n"
        "**Title:** ${item.title}\n"
        "**State:** ${item.state}\n"
        "**Type:** ${item.type}\n"
        "**Description:** ${item.description}",
      );
    } catch (e) {
      _sendAssistant(emit, "❌ Error fetching ticket: $e");
    }
  }

  Future<void> _handleGetAllTickets(Emitter<ChatState> emit) async {
    try {
      final list = await ticketService.getWorkItems();

      if (list.isEmpty) {
        return _sendAssistant(emit, "📭 No tickets found.");
      }

      final buffer = StringBuffer("📋 All Tickets:\n\n");

      for (var item in list) {
        buffer.writeln("• **${item.id}** — ${item.title} (${item.state})");
      }

      _sendAssistant(emit, buffer.toString());
    } catch (e) {
      _sendAssistant(emit, "❌ Failed: $e");
    }
  }

  Future<void> _handleUpdateTicket(String text, Emitter<ChatState> emit) async {
    try {
      final idString = _extractField(text, "id");
      if (idString == null)
        return _sendAssistant(emit,
            "⚠️ Provide ID.\n Example: Update ticket:3 title: new title description:new description state: Doing");

      final id = int.tryParse(idString);

      final title = _extractField(text, "title");
      final desc = _extractField(text, "description");
      final state = _extractField(text, "state");

      if (title == null && desc == null && state == null) {
        return _sendAssistant(emit, "⚠️ Provide at least one field to update.");
      }

      await ticketService.updateWorkItem(
        id: id!,
        title: title,
        description: desc,
        state: state,
      );

      _sendAssistant(emit, "✅ Ticket $id updated successfully.");
    } catch (e) {
      _sendAssistant(emit, "❌ Failed updating ticket: $e");
    }
  }

  Future<void> _handleDeleteTicket(String text, Emitter<ChatState> emit) async {
    try {
      final idString = _extractField(text, "id");
      if (idString == null) {
        return _sendAssistant(
            emit, "⚠️ Provide ID.\nExample: `delete ticket id: 101`");
      }

      final id = int.tryParse(idString);

      await ticketService.deleteWorkItem(id!);

      _sendAssistant(emit, "🗑 Ticket $id deleted.");
    } catch (e) {
      _sendAssistant(emit, "❌ Delete failed: $e");
    }
  }

  Future<void> _handleAiChat(String text, Emitter<ChatState> emit) async {
    emit(ChatLoading());
    try {
      final result = await chatRepository.sendGeminiMessage(text);

      final assistantMessage = Message(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        role: Role.assistant,
        content: result,
        timestamp: DateTime.now(),
      );

      _messages.add(assistantMessage);
      emit(ChatLoaded(messages: List.from(_messages)));
    } catch (e) {
      emit(ChatError(e.toString()));
    }
  }

  void _sendAssistant(Emitter<ChatState> emit, String text) {
    final assistantMsg = Message(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      role: Role.assistant,
      content: text,
      timestamp: DateTime.now(),
    );
    _messages.add(assistantMsg);
    emit(ChatLoaded(messages: List.from(_messages)));
  }

  String? _extractField(String text, String field) {
    final regex = RegExp(
      "$field[:=]\\s*(.*?)(?=\\s+[a-zA-Z]+[:=]|\\s*\$)",
      caseSensitive: false,
      dotAll: true,
    );
    return regex.firstMatch(text)?.group(1)?.trim();
  }

  void _addUserMessage(String text, Emitter<ChatState> emit) {
    final userMessage = Message(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      role: Role.user,
      content: text,
      timestamp: DateTime.now(),
    );
    _messages.add(userMessage);
    emit(ChatLoaded(messages: List.from(_messages)));
  }
}

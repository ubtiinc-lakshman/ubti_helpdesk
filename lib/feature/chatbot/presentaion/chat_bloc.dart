import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../services/azure_ticket_service.dart';
import '../data/chat_repository.dart';
import '../domain/message.dart';
import 'chat_event.dart';
import 'chat_state.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final ChatRepository chatRepository;
  final TicketService ticketService;
  final List<Message> _messages = [];

  ChatBloc({required this.chatRepository, required this.ticketService})
      : super(ChatInitial()) {
    on<LoadHistoryEvent>(_onLoadHistory);
    on<SendMessageEvent>(_onSendMessage);
  }

  void _onLoadHistory(LoadHistoryEvent event, Emitter<ChatState> emit) {
    emit(ChatLoaded(messages: List.from(_messages)));
  }

  Future<void> _onSendMessage(
      SendMessageEvent event, Emitter<ChatState> emit) async {
    if (event.text.trim().isEmpty) return;

    if (event.text.toLowerCase().startsWith('create a ticket')) {
      final title = event.text.replaceFirst(
          RegExp(r'create a ticket[: ]+', caseSensitive: false), '');
      await ticketService.createTicket(title, "Created via AI prompt");
      final assistantMessage = Message(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        role: Role.assistant,
        content:
            'Ticket "$title" created successfully!. Please check your azure board for detail view',
        timestamp: DateTime.now(),
      );
      _messages.add(assistantMessage);
      emit(ChatLoaded(messages: List.from(_messages)));
    }

    // Add user message locally
    final userMessage = Message(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      role: Role.user,
      content: event.text.trim(),
      timestamp: DateTime.now(),
    );

    _messages.add(userMessage);
    emit(ChatLoaded(messages: List.from(_messages)));

    emit(ChatLoading());
    try {
      //1st one for chat gpt api
      // final assistantMessage = await chatRepository.sendMessage(event.text.trim(), history: _messages);
      // 2nd one for gemini api
      final result = await chatRepository.sendGeminiMessage(event.text.trim());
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
}

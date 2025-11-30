import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../common/widget/common_appbar.dart';
import '../domain/message.dart';
import 'chat_bloc.dart';
import 'chat_event.dart';
import 'chat_state.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  void _send() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    context.read<ChatBloc>().add(SendMessageEvent(text));
    _controller.clear();
    _scrollToBottomDelayed();
  }

  void _scrollToBottomDelayed() {
    Future.delayed(const Duration(milliseconds: 300), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return CommonAppBarWrapper(
      child: Scaffold(
        extendBodyBehindAppBar: true, // makes AppBar sit over gradient
        //   backgroundColor: Colors.black,

        appBar: CommonAppBar(
          title: "AI Helpdesk",
          textStyle: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).primaryColor,
          ),
        ),

        body: Stack(
          children: [
            SafeArea(
              child: Column(
                children: [
                  Expanded(
                    child: BlocConsumer<ChatBloc, ChatState>(
                      listener: (context, state) {
                        if (state is ChatError) {
                          final snack = SnackBar(content: Text(state.message));
                          ScaffoldMessenger.of(context).showSnackBar(snack);
                        }
                        _scrollToBottomDelayed();
                      },
                      builder: (context, state) {
                        List<Message> messages = [];
                        if (state is ChatLoaded) messages = state.messages;

                        return ListView.builder(
                          controller: _scrollController,
                          padding: const EdgeInsets.symmetric(
                              vertical: 12, horizontal: 14),
                          itemCount:
                              messages.length + (state is ChatLoading ? 1 : 0),
                          itemBuilder: (context, index) {
                            if (index >= messages.length) {
                              return const Padding(
                                padding: EdgeInsets.symmetric(vertical: 8),
                                child: Row(
                                  children: [
                                    SizedBox(width: 12),
                                    Text(
                                      "AI is typing...",
                                      style: TextStyle(color: Colors.black45),
                                    ),
                                  ],
                                ),
                              );
                            }

                            final msg = messages[index];
                            final isUser = msg.role == Role.user;

                            return Align(
                              alignment: isUser
                                  ? Alignment.centerRight
                                  : Alignment.centerLeft,
                              child: _glassBubble(msg.content, isUser),
                            );
                          },
                        );
                      },
                    ),
                  ),
                  _buildInputArea(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---- GLASS CHAT BUBBLE ----
  Widget _glassBubble(String text, bool isUser) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Container(
            padding: const EdgeInsets.all(14),
            margin: EdgeInsets.only(
              left: isUser ? 80 : 0,
              right: isUser ? 0 : 80,
            ),
            decoration: BoxDecoration(
              color: isUser
                  ? Colors.black.withOpacity(0.25)
                  : Colors.black.withOpacity(0.15),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: Colors.black.withOpacity(0.2),
              ),
            ),
            child: Text(
              text,
              style: const TextStyle(
                color: Colors.black,
                fontSize: 15,
                height: 1.35,
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ---- MODERN INPUT FIELD (MATCHES BACKGROUND) ----
  Widget _buildInputArea() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      color: Colors.transparent, // <– FIXED: Matches background

      child: Row(
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: Colors.black.withOpacity(0.2),
                    ),
                  ),
                  child: TextField(
                    controller: _controller,
                    style: const TextStyle(color: Colors.black),
                    decoration: const InputDecoration(
                      hintText: 'Ask anything or Describe your issue...',
                      hintStyle: TextStyle(color: Colors.black),
                      border: InputBorder.none,
                    ),
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) => _send(),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          GestureDetector(
            onTap: _send,
            child: CircleAvatar(
              radius: 26,
              backgroundColor: Theme.of(context).primaryColor,
              child: Icon(Icons.arrow_upward_rounded, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}

import 'dart:ui';

import 'package:flutter/material.dart';

class AiChatScreen extends StatefulWidget {
  const AiChatScreen({super.key});

  @override
  State<AiChatScreen> createState() => _AiChatScreenState();
}

class _AiChatScreenState extends State<AiChatScreen> {
  final List<Map<String, String>> messages = [
    {"sender": "ai", "text": "Hello Ranjith 👋 How can I help you today?"}
  ];

  final TextEditingController controller = TextEditingController();
  bool isTyping = false;

  void sendMessage() {
    final msg = controller.text.trim();
    if (msg.isEmpty) return;
    setState(() {
      messages.add({"sender": "user", "text": msg});
      controller.clear();
      isTyping = true;
    });

    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        isTyping = false;
        messages.add({
          "sender": "ai",
          "text": "Great question! Here's what I found about \"$msg\" 🤖✨"
        });
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Animated gradient background
          AnimatedContainer(
            duration: const Duration(seconds: 3),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF0F2027),
                  Color(0xFF203A43),
                  Color(0xFF2C5364)
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          // Chat content
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 10),
                const Text(
                  "Smart AI Assistant",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: messages.length,
                    itemBuilder: (context, index) {
                      final msg = messages[index];
                      final isAI = msg["sender"] == "ai";

                      return Align(
                        alignment:
                            isAI ? Alignment.centerLeft : Alignment.centerRight,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 14),
                              padding: const EdgeInsets.all(14),
                              constraints: const BoxConstraints(maxWidth: 280),
                              decoration: BoxDecoration(
                                color: isAI
                                    ? Colors.white.withOpacity(0.15)
                                    : Colors.blueAccent.withOpacity(0.20),
                                border: Border.all(
                                    color: Colors.white.withOpacity(0.15)),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                msg["text"]!,
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // Typing indicator
                if (isTyping)
                  const Padding(
                    padding: EdgeInsets.only(bottom: 12),
                    child: Row(
                      children: [
                        SizedBox(width: 16),
                        Text("AI is typing...",
                            style: TextStyle(color: Colors.white70)),
                      ],
                    ),
                  ),

                // Input box
                Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                  color: Colors.transparent,
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(25),
                            border: Border.all(
                                color: Colors.white.withOpacity(0.2)),
                          ),
                          child: TextField(
                            controller: controller,
                            style: const TextStyle(color: Colors.white),
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              hintText: "Ask something...",
                              hintStyle: TextStyle(color: Colors.white54),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      GestureDetector(
                        onTap: sendMessage,
                        child: const CircleAvatar(
                          radius: 26,
                          backgroundColor: Colors.blueAccent,
                          child: Icon(Icons.send, color: Colors.white),
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}

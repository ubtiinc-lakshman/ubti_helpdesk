import 'package:flutter/material.dart';

import '../../feature/chatbot/presentaion/chat_screen.dart';
import '../../feature/login/presentation/login_screen_new.dart';
import '../../feature/profile/profile_screen.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings, bool isLoggedIn) {
    // Login redirect logic
    if (isLoggedIn && settings.name != '/login') {
      return MaterialPageRoute(
        builder: (_) => const LoginScreenNew(),
      );
    }

    switch (settings.name) {
      case '/':
      case '/login':
        return MaterialPageRoute(
          builder: (_) => const LoginScreenNew(),
        );

      case '/chat':
        return MaterialPageRoute(
          builder: (_) => const ChatScreen(),
        );

      case '/profile':
        return MaterialPageRoute(builder: (_) => const ProfileScreen());

      default:
        return MaterialPageRoute(
          builder: (_) => const LoginScreenNew(),
        );
    }
  }
}

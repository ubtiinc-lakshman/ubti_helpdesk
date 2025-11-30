import 'package:flutter/material.dart';
import 'package:ubti_helpdesk/feature/home_screen.dart';
import 'package:ubti_helpdesk/feature/on_boarding_screen.dart';

import '../../feature/chatbot/presentaion/chat_screen.dart';
import '../../feature/login/presentation/login_screen.dart';
import '../../feature/profile/profile_screen.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings, bool isLoggedIn) {

    switch (settings.name) {
      case RouteName.default_route:
      case RouteName.login:
        return MaterialPageRoute(
          builder: (_) => const LoginScreen(),
        );

      case RouteName.chat:
        return MaterialPageRoute(
          builder: (_) => const ChatScreen(),
        );

      case RouteName.profile:
        return MaterialPageRoute(builder: (_) => ProfileScreen());

      case RouteName.home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());

      case RouteName.on_board:
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());

      default:
        return MaterialPageRoute(
          builder: (_) => const LoginScreen(),
        );
    }
  }
}

class RouteName {
  static const default_route = "/";
  static const home = "/home";
  static const login = "/login";
  static const chat = "/chat";
  static const profile = "/profile";
  static const on_board = "/on_board";
}
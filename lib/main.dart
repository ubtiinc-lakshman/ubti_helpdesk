import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ubti_helpdesk/core/network/gemini_api_client.dart';
import 'package:ubti_helpdesk/feature/chatbot/presentaion/chat_screen.dart';
import 'package:ubti_helpdesk/feature/login/domain/login_user_logic.dart';
import 'package:ubti_helpdesk/services/azure_ticket_service.dart';
import 'package:ubti_helpdesk/services/microsoft_auth_service.dart';

import 'core/network/api_client.dart';
import 'feature/chatbot/data/chat_repository.dart';
import 'feature/chatbot/presentaion/chat_bloc.dart';
import 'feature/login/data/login_data_source_usacase_impl.dart';
import 'feature/login/data/login_data_source_usecase.dart';
import 'feature/login/data/login_repository_impl.dart';
import 'feature/login/domain/login_repository.dart';
import 'feature/login/presentation/bloc/login_bloc.dart';
import 'feature/login/presentation/login_screen_new.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: ".env");

  final apiClient = ApiClient();
  final geminiClient = GeminiApiClient();
  final ticketService = TicketService(
    organization: "YOUR_ORG",
    project: "YOUR_PROJECT",
    pat: "YOUR_PAT",
  );

  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString("token");

  final chatRepository = ChatRepository(
    apiClient: apiClient,
    geminiApiClient: geminiClient,
  );
  final client = http.Client();
  final msalService = MicrosoftAuthService();
  final authRemote = AuthRemoteDataSourceImpl(client);
  final authRepository = AuthRepositoryImpl(authRemote);
  final loginLogic = LoginUserLogic(authRepository, msalService);
  runZonedGuarded(() {
    runApp(
      MultiRepositoryProvider(
        providers: [
          RepositoryProvider<AuthRemoteDataSource>.value(value: authRemote),
          RepositoryProvider<AuthRepository>.value(value: authRepository),
          RepositoryProvider<LoginUserLogic>.value(value: loginLogic),
          RepositoryProvider.value(value: chatRepository),
          RepositoryProvider.value(value: ticketService),
        ],
        child: MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (context) => LoginBloc(
                loginUserLogic: context.read<LoginUserLogic>(),
              ),
            ),
            BlocProvider(
              create: (context) => ChatBloc(
                chatRepository: context.read<ChatRepository>(),
                ticketService: context.read<TicketService>(),
              ),
            ),
          ],
          child: MyApp(isLoggedIn: token != null),
        ),
      ),
    );
  }, (error, stack) {
    print('Caught error: $error');
    print('Stack trace: $stack');
  });
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;

  const MyApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart AI Helpdesk',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: isLoggedIn ? const ChatScreen() : const LoginScreenNew(),
    );
  }
}

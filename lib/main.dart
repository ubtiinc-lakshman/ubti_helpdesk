import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ubti_helpdesk/core/network/gemini_api_client.dart';
import 'package:ubti_helpdesk/feature/chatbot/presentaion/chat_screen.dart';
import 'package:ubti_helpdesk/services/azure_ticket_service.dart';

import 'core/network/api_client.dart';
import 'feature/chatbot/data/chat_repository.dart';
import 'feature/chatbot/presentaion/chat_bloc.dart';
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
  SharedPreferences prefs = await SharedPreferences.getInstance();
  final token = prefs.getString("token");
  final chatRepository =
      ChatRepository(apiClient: apiClient, geminiApiClient: geminiClient);
  runApp(MyApp(
    isLoggedIn: token != null,
    chatRepository: chatRepository,
    ticketService: ticketService,
  ));
}

class MyApp extends StatelessWidget {
  final ChatRepository chatRepository;
  final TicketService ticketService;
  final bool isLoggedIn;

  const MyApp(
      {super.key,
      required this.chatRepository,
      required this.ticketService,
      required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider.value(
      value: chatRepository,
      child: MaterialApp(
        title: 'Smart AI Helpdesk',
        theme: ThemeData(primarySwatch: Colors.blue),
        home: !isLoggedIn
            ? const LoginScreenNew()
            : BlocProvider(
                create: (_) => ChatBloc(
                    chatRepository: chatRepository,
                    ticketService: ticketService),
                child: const ChatScreen(),
              ),
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'Welcome to DF',
            ),
            TextButton(
                onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const ChatScreen()),
                    ),
                child: const Text("Click here to Login")),
          ],
        ),
      ),
    );
  }
}

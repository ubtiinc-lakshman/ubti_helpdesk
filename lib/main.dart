import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_web_plugins/flutter_web_plugins.dart';
import 'package:http/http.dart' as http;
import 'package:ubti_helpdesk/core/network/gemini_api_client.dart';
import 'package:ubti_helpdesk/feature/login/domain/login_user_logic.dart';
import 'package:ubti_helpdesk/services/azure_ticket_service.dart';
import 'package:ubti_helpdesk/services/microsoft_auth_service.dart';

import 'core/model/project_config_model.dart';
import 'core/network/api_client.dart';
import 'core/network/network_logic.dart';
import 'core/route/route_generator.dart';
import 'core/storage/local_storage.dart';
import 'feature/chatbot/data/chat_repository.dart';
import 'feature/chatbot/presentaion/chat_bloc.dart';
import 'feature/login/data/login_data_source_usacase_impl.dart';
import 'feature/login/data/login_data_source_usecase.dart';
import 'feature/login/data/login_repository_impl.dart';
import 'feature/login/domain/login_repository.dart';
import 'feature/login/presentation/bloc/login_bloc.dart';

AppProjectResponse? projectConfig;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
// Use path URL strategy to remove the # from URL
  setUrlStrategy(PathUrlStrategy());
  await dotenv.load(fileName: ".env");
// Fetch token BEFORE app loads
  if (projectConfig == null) {
    projectConfig = await NetworkLogic().fetchProjectConfigAPI();
  }
  final apiClient =
      ApiClient(apiKey: projectConfig?.appProject?.openAiKey ?? '');
  final geminiClient =
      GeminiApiClient(apiKey: projectConfig?.appProject?.geminiKey ?? '');
  final ticketService = AzureBoardService(
    organization: projectConfig?.appProject?.organisation ?? '',
    project: projectConfig?.appProject?.project ?? '',
    pat: projectConfig?.appProject?.pat ?? '',
  );

  await LocalStorage.init(); // <-- shared preference initialize here
  final isLoggedIn = LocalStorage.prefs.getBool("isLoggedIn") ?? false;
  LocalStorage.prefs
      .setString("clientId", projectConfig?.appProject?.clientId ?? '');
  LocalStorage.prefs
      .setString("authority", projectConfig?.appProject?.authority ?? '');

  final chatRepository = ChatRepository(
    apiClient: apiClient,
    geminiApiClient: geminiClient,
  );
  final client = http.Client();

  final msalService = MicrosoftAuthService(
    authority: projectConfig?.appProject?.authority ?? '',
    clientId: projectConfig?.appProject?.clientId ?? '',
  );
  final authRemote = AuthRemoteDataSourceImpl(client);
  final authRepository = AuthRepositoryImpl(authRemote);
  final loginLogic = LoginUserLogic(authRepository, msalService);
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
              ticketService: context.read<AzureBoardService>(),
            ),
          ),
        ],
        child: MyApp(isLoggedIn: isLoggedIn),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;

  const MyApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart AI Helpdesk',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: isLoggedIn ? RouteName.home : RouteName.login,
      onGenerateRoute: (settings) =>
          RouteGenerator.generateRoute(settings, isLoggedIn),
    );
  }
}

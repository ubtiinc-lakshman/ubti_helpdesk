import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_web_plugins/flutter_web_plugins.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ubti_helpdesk/core/network/gemini_api_client.dart';
import 'package:ubti_helpdesk/feature/login/domain/login_user_logic.dart';
import 'package:ubti_helpdesk/services/azure_ticket_service.dart';
import 'package:ubti_helpdesk/services/microsoft_auth_service.dart';

import 'core/model/token_model.dart';
import 'core/network/api_client.dart';
import 'core/route/route_generator.dart';
import 'feature/chatbot/data/chat_repository.dart';
import 'feature/chatbot/presentaion/chat_bloc.dart';
import 'feature/login/data/login_data_source_usacase_impl.dart';
import 'feature/login/data/login_data_source_usecase.dart';
import 'feature/login/data/login_repository_impl.dart';
import 'feature/login/domain/login_repository.dart';
import 'feature/login/presentation/bloc/login_bloc.dart';

TokenModel? patToken;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Fetch token BEFORE app loads
  if (patToken == null) {
    patToken = await fetchTokenFromAPI();
  }
// Use path URL strategy to remove the # from URL
  setUrlStrategy(PathUrlStrategy());
  await dotenv.load(fileName: ".env");

  final apiClient = ApiClient();
  final geminiClient = GeminiApiClient();
  final ticketService = AzureBoardService(
    organization: "OneByteArmy",
    project: "Ubtiinc_point",
    pat: patToken?.appTokenByPk?.userpat ?? '',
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
                ticketService: context.read<AzureBoardService>(),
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
      initialRoute: '/',
      onGenerateRoute: (settings) =>
          RouteGenerator.generateRoute(settings, isLoggedIn),
    );
  }
}

Future<TokenModel?> fetchTokenFromAPI() async {
  try {
    final response = await http.get(
      Uri.parse("https://ubtiinc-point.hasura.app/api/rest/token/10202"),
      headers: {
        "x-hasura-admin-secret":
            "71HMEJbc4sd8YXRRDXd4dE4YP0Y0ue3BwDBFs9Z5lfFPWnQRNiieSdC1F1wIRaew",
        "content-type": "application/json",
      },
    );
    if (response.statusCode == 200) {
      final data = TokenModel.fromJson(jsonDecode(response.body));
      return data;
    }
  } catch (e) {
    print("Token fetch error: $e");
  }

  return null;
}

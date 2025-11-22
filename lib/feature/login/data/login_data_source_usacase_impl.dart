import 'dart:convert';

import 'package:http/http.dart' as http;

import 'login_data_source_usecase.dart';
import 'login_dto.dart';

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final http.Client client;

  AuthRemoteDataSourceImpl(this.client);

  @override
  Future<UserDataModel> login(String email, String password) async {
    final response = await client.post(
      Uri.parse("https://example.com/login"),
      body: {'email': email, 'password': password},
    );

    return UserDataModel.fromJson(jsonDecode(response.body));
  }
}

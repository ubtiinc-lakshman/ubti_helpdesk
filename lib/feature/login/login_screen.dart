/*
import 'package:flutter/material.dart';
import 'package:ubti_helpdesk/feature/chatbot/presentaion/chat_screen.dart';

import '../../core/network/auth_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _authService = AuthService(baseUrl: 'http://localhost:3000');

  bool _isLoading = false;
  String? _errorMessage;
  List<dynamic>? _roles;

  void _login() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _roles = null;
    });

    try {
      final userData = await _authService.login(
        _emailController.text.trim(),
        _passwordController.text.trim(),
      );

      final userId = userData['user']['id'];
      print('Login success!');
      print('User ID: ${userId['UserID']}');
      print('Tenant: ${userId['TenantID']}');

      final roles = await _authService.getRoles(userId);

      setState(() {
        _roles = roles;
        _isLoading = false;
      });

      // For demo, show roles in a dialog
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Login Successful'),
          content: Text('User roles: ${roles.join(', ')}'),
          actions: [
            TextButton(
              onPressed: () => {
                Navigator.pop(context),
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => const ChatScreen()))
              },
              child: const Text('OK'),
            ),
          ],
        ),
      );
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('DF Login')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(labelText: 'Email'),
              keyboardType: TextInputType.emailAddress,
              enabled: !_isLoading,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _passwordController,
              decoration: const InputDecoration(labelText: 'Password'),
              obscureText: true,
              enabled: !_isLoading,
            ),
            const SizedBox(height: 24),
            if (_errorMessage != null)
              Text(
                _errorMessage!,
                style: const TextStyle(color: Colors.red),
              ),
            if (_isLoading)
              const CircularProgressIndicator()
            else
              ElevatedButton(
                onPressed: _login,
                child: const Text('Login'),
              ),
            if (_roles != null) ...[
              const SizedBox(height: 20),
              Text('Roles: ${_roles!.join(', ')}'),
            ],
          ],
        ),
      ),
    );
  }
}
*/

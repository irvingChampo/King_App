// lib/features/auth/presentation/pages/login_page.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import 'register_page.dart';

class LoginPage extends StatefulWidget {
const LoginPage({super.key});
@override
State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
final _usernameController = TextEditingController();
final _passwordController = TextEditingController();

@override
void dispose() {
_usernameController.dispose();
_passwordController.dispose();
super.dispose();
}

void _login() {
FocusScope.of(context).unfocus();
final username = _usernameController.text.trim();
final password = _passwordController.text.trim();
if (username.isNotEmpty && password.isNotEmpty) {
Provider.of<AuthProvider>(context, listen: false).login(username, password);
}
}

@override
Widget build(BuildContext context) {
return Scaffold(
body: Center(
child: SingleChildScrollView(
padding: const EdgeInsets.all(24.0),
child: Column(
mainAxisAlignment: MainAxisAlignment.center,
crossAxisAlignment: CrossAxisAlignment.stretch,
children: [
Image.asset('assets/images/kings_league_logo.jpeg', height: 150),
const SizedBox(height: 40),
Text('Bienvenido', textAlign: TextAlign.center, style: Theme.of(context).textTheme.displayLarge),
const SizedBox(height: 24),
TextField(controller: _usernameController, decoration: const InputDecoration(labelText: 'Usuario'), style: Theme.of(context).textTheme.bodyMedium),
const SizedBox(height: 16),
TextField(controller: _passwordController, decoration: const InputDecoration(labelText: 'Contraseña'), obscureText: true, style: Theme.of(context).textTheme.bodyMedium),
const SizedBox(height: 32),
Consumer<AuthProvider>(
builder: (context, authProvider, child) {
if (authProvider.state == AuthState.error) {
return Padding(
padding: const EdgeInsets.only(bottom: 16.0),
child: Text(authProvider.errorMessage, textAlign: TextAlign.center, style: TextStyle(color: Theme.of(context).colorScheme.error)),
);
}
return const SizedBox.shrink();
},
),
Consumer<AuthProvider>(
builder: (context, authProvider, child) {
if (authProvider.state == AuthState.loading) {
return const Center(child: CircularProgressIndicator());
}
return ElevatedButton(onPressed: _login, child: const Text('INICIAR SESIÓN'));
},
),
const SizedBox(height: 16),
TextButton(
onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const RegisterPage())),
child: Text('¿No tienes cuenta? Regístrate', style: TextStyle(color: Theme.of(context).primaryColor)),
),
],
),
),
),
);
}
}
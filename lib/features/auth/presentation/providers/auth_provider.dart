// lib/features/auth/presentation/providers/auth_provider.dart
import 'package:flutter/material.dart';
import '../../domain/entities/user.dart';
import '../../domain/usecases/check_auth_status.dart';
import '../../domain/usecases/login_user.dart';
import '../../domain/usecases/logout_user.dart';
import '../../domain/usecases/register_user.dart';

enum AuthState { initial, loading, authenticated, error }

class AuthProvider extends ChangeNotifier {
  final LoginUser loginUserUseCase;
  final RegisterUser registerUserUseCase;
  final CheckAuthStatus checkAuthStatusUseCase;
  final LogoutUser logoutUserUseCase;

  AuthProvider({
    required this.loginUserUseCase,
    required this.registerUserUseCase,
    required this.checkAuthStatusUseCase,
    required this.logoutUserUseCase,
  });

  AuthState _state = AuthState.initial;
  String _errorMessage = '';
  User? _user;

  AuthState get state => _state;
  String get errorMessage => _errorMessage;
  User? get user => _user;

  void _setState(AuthState newState) {
    _state = newState;
    notifyListeners();
  }

  Future<void> login(String username, String password) async {
    _setState(AuthState.loading);
    final result = await loginUserUseCase(username, password);
    result.fold(
          (failure) {
        _errorMessage = failure.message;
        _setState(AuthState.error);
      },
          (user) {
        _user = user;
        _setState(AuthState.authenticated);
      },
    );
  }

  Future<void> register({ required String username, required String email, required String password }) async {
    _setState(AuthState.loading);
    final result = await registerUserUseCase(username: username, email: email, password: password);
    result.fold(
          (failure) {
        _errorMessage = failure.message;
        _setState(AuthState.error);
      },
          (user) {
        _user = user;
        _setState(AuthState.authenticated);
      },
    );
  }

  Future<void> checkAuthentication() async {
    final result = await checkAuthStatusUseCase();
    result.fold(
          (failure) => _setState(AuthState.initial),
          (user) {
        _user = user;
        _setState(AuthState.authenticated);
      },
    );
  }

  Future<void> logout() async {
    await logoutUserUseCase();
    _user = null;
    _setState(AuthState.initial);
  }
}

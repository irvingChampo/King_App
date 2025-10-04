// lib/features/auth/domain/repositories/auth_repository.dart

import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/user.dart';

abstract class AuthRepository {
  // El método devolverá o un 'Failure' a la izquierda, o un 'User' a la derecha.
  Future<Either<Failure, User>> login(String username, String password);

  Future<Either<Failure, User>> register({
    required String username,
    required String email,
    required String password,
  });
  Future<Either<Failure, User>> checkAuthStatus();
  Future<Either<Failure, void>> logout();
}
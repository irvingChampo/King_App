// lib/features/auth/domain/usecases/login_user.dart

import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class LoginUser {
  final AuthRepository repository;
  // El caso de uso depende del contrato, no de la implementación.
  LoginUser(this.repository);
  // El método 'call' permite que la clase sea tratada como una función.
  Future<Either<Failure, User>> call(String username, String password) async {
    return await repository.login(username, password);
  }
}
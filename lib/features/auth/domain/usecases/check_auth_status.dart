// lib/features/auth/domain/usecases/check_auth_status.dart

import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class CheckAuthStatus {
  final AuthRepository repository;
  CheckAuthStatus(this.repository);
  Future<Either<Failure, User>> call() async {
    return await repository.checkAuthStatus();
  }
}
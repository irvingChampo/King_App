import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../repositories/player_repository.dart';

class DeletePlayer {
  final PlayerRepository repository;
  DeletePlayer(this.repository);
  Future<Either<Failure, void>> call(String id) async {
    return await repository.deletePlayer(id);
  }
}
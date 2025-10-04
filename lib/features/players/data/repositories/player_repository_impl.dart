import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/player.dart';
import '../../domain/repositories/player_repository.dart';
import '../datasources/player_remote_data_source.dart';

class PlayerRepositoryImpl implements PlayerRepository {
  final PlayerRemoteDataSource remoteDataSource;
  PlayerRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, Player>> createPlayer({
    required String nombre,
    required int edad,
    required String posicion,
    required String piernaAbil,
    required String equipo,
  }) async {
    try {
      final newPlayer = await remoteDataSource.createPlayer(
        nombre: nombre,
        edad: edad,
        posicion: posicion,
        piernaAbil: piernaAbil,
        equipo: equipo,
      );
      return Right(newPlayer);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on CacheException {
      return Left(CacheFailure('No hay sesión activa.'));
    }
  }
  
  @override
  Future<Either<Failure, List<Player>>> getPlayers() async {
    try {
      final players = await remoteDataSource.getPlayers();
      return Right(players);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on CacheException {
      return Left(CacheFailure('No hay sesión activa.'));
    }
  }

  @override
  Future<Either<Failure, void>> deletePlayer(String id) async {
    try {
      await remoteDataSource.deletePlayer(id);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on CacheException {
      return Left(CacheFailure('No hay sesión activa.'));
    }
  }
}
// lib/features/players/domain/usecases/create_player.dart

import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/player.dart';
import '../repositories/player_repository.dart';

class CreatePlayer {
  final PlayerRepository repository;

  CreatePlayer(this.repository);

  // El caso de uso recibe los datos del jugador a crear
  Future<Either<Failure, Player>> call({
    required String nombre,
    required int edad,
    required String posicion,
    required String piernaAbil,
    required String equipo,
  }) async {
    return await repository.createPlayer(
      nombre: nombre,
      edad: edad,
      posicion: posicion,
      piernaAbil: piernaAbil,
      equipo: equipo,
    );
  }
}
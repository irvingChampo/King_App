import 'package:flutter/material.dart';
import '../../domain/entities/player.dart';
import '../../domain/usecases/create_player.dart'; // <-- IMPORTA EL NUEVO CASO DE USO
import '../../domain/usecases/delete_player.dart';
import '../../domain/usecases/get_players.dart';

enum PlayerState { initial, loading, loaded, error }

class PlayerProvider extends ChangeNotifier {
  final GetPlayers getPlayersUseCase;
  final CreatePlayer createPlayerUseCase; // <-- AÑADE EL CASO DE USO
  final DeletePlayer deletePlayerUseCase;

  PlayerProvider({
    required this.getPlayersUseCase,
    required this.createPlayerUseCase, // <-- AÑADE AL CONSTRUCTOR
    required this.deletePlayerUseCase,
  });

  PlayerState _state = PlayerState.initial;
  String _errorMessage = '';
  List<Player> _players = [];

  PlayerState get state => _state;
  String get errorMessage => _errorMessage;
  List<Player> get players => _players;

  void _setState(PlayerState newState) {
    _state = newState;
    notifyListeners();
  }

  Future<void> fetchPlayers() async {
    _setState(PlayerState.loading);
    final result = await getPlayersUseCase();
    result.fold(
          (failure) {
        _errorMessage = failure.message;
        _setState(PlayerState.error);
      },
          (players) {
        _players = players;
        _setState(PlayerState.loaded);
      },
    );
  }

  Future<void> removePlayer(String id) async {
    // Optimistic UI: remove from list immediately
    final playerIndex = _players.indexWhere((p) => p.id == id);
    if (playerIndex == -1) return;
    final removedPlayer = _players.removeAt(playerIndex);
    notifyListeners();

    final result = await deletePlayerUseCase(id);
    result.fold(
          (failure) {
        // If deletion fails, add the player back and show an error
        _players.insert(playerIndex, removedPlayer);
        _errorMessage = failure.message;
        notifyListeners();
      },
          (success) {
        // Deletion was successful on the server
      },
    );
  }
  // AÑADE ESTE NUEVO MÉTODO
  Future<void> addPlayer({
    required String nombre,
    required int edad,
    required String posicion,
    required String piernaAbil,
    required String equipo,
  }) async {
    _setState(PlayerState.loading);
    final result = await createPlayerUseCase(
      nombre: nombre,
      edad: edad,
      posicion: posicion,
      piernaAbil: piernaAbil,
      equipo: equipo,
    );
    result.fold(
          (failure) {
        _errorMessage = failure.message;
        _setState(PlayerState.error);
      },
          (newPlayer) {
        // Añade el nuevo jugador a la lista y notifica
        _players.add(newPlayer);
        _setState(PlayerState.loaded);
      },
    );
  }
}
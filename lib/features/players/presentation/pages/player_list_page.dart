// lib/features/players/presentation/pages/player_list_page.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:transaccional_flutter/features/players/presentation/pages/add_player_page.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../providers/player_provider.dart';
import '../widgets/player_card.dart';

class PlayerListPage extends StatefulWidget {
  const PlayerListPage({super.key});

  @override
  State<PlayerListPage> createState() => _PlayerListPageState();
}

class _PlayerListPageState extends State<PlayerListPage> {
  @override
  void initState() {
    super.initState();
    // Usamos addPostFrameCallback para asegurarnos que el context esté disponible
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<PlayerProvider>(context, listen: false).fetchPlayers();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Jugadores de la Liga'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Provider.of<AuthProvider>(context, listen: false).logout();
            },
          )
        ],
      ),
      body: Consumer<PlayerProvider>(
        builder: (context, playerProvider, child) {
          if (playerProvider.state == PlayerState.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (playerProvider.state == PlayerState.error) {
            return Center(child: Text(playerProvider.errorMessage));
          }
          if (playerProvider.players.isEmpty) {
            return const Center(child: Text('No hay jugadores en la lista.'));
          }
          return RefreshIndicator(
            onRefresh: () => playerProvider.fetchPlayers(),
            child: ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: playerProvider.players.length,
              itemBuilder: (context, index) {
                final player = playerProvider.players[index];
                return PlayerCard(player: player);
              },
            ),
          );
        },
      ),
      // AÑADE ESTE BOTÓN FLOTANTE
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const AddPlayerPage()),
          );
        },
        backgroundColor: Theme.of(context).primaryColor,
        child: const Icon(Icons.add, color: Colors.black),
      ),
    );
  }
}
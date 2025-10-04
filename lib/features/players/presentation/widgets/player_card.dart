import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../domain/entities/player.dart';
import '../providers/player_provider.dart';

class PlayerCard extends StatelessWidget {
  final Player player;
  const PlayerCard({super.key, required this.player});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    player.nombre,
                    style: textTheme.headlineMedium?.copyWith(color: colorScheme.primary, fontSize: 22),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.delete_outline, color: colorScheme.error),
                  onPressed: () {
                    Provider.of<PlayerProvider>(context, listen: false).removePlayer(player.id);
                  },
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(player.equipo, style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold)),
            const Divider(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildInfoChip('Posición', player.posicion),
                _buildInfoChip('Edad', player.edad.toString()),
                _buildInfoChip('Pierna', player.piernaAbil),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoChip(String label, String value) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        const SizedBox(height: 2),
        Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      ],
    );
  }
}
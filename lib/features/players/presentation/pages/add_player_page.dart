// lib/features/players/presentation/pages/add_player_page.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../domain/entities/player.dart';
import '../providers/player_provider.dart';

class AddPlayerPage extends StatefulWidget {
  const AddPlayerPage({super.key});

  @override
  State<AddPlayerPage> createState() => _AddPlayerPageState();
}

class _AddPlayerPageState extends State<AddPlayerPage> {
  final _formKey = GlobalKey<FormState>();
  final _nombreController = TextEditingController();
  final _edadController = TextEditingController();
  final _posicionController = TextEditingController();
  final _piernaController = TextEditingController();
  final _equipoController = TextEditingController();

  @override
  void dispose() {
    _nombreController.dispose();
    _edadController.dispose();
    _posicionController.dispose();
    _piernaController.dispose();
    _equipoController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final playerProvider = Provider.of<PlayerProvider>(context, listen: false);

      playerProvider.addPlayer(
        nombre: _nombreController.text,
        edad: int.parse(_edadController.text),
        posicion: _posicionController.text,
        piernaAbil: _piernaController.text,
        equipo: _equipoController.text,
      );

      // Esperamos el resultado y cerramos la página si todo fue bien
      playerProvider.addListener(() {
        if (playerProvider.state == PlayerState.loaded && mounted) {
          Navigator.of(context).pop();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Añadir Nuevo Jugador')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _nombreController,
                decoration: const InputDecoration(labelText: 'Nombre'),
                validator: (value) => value!.isEmpty ? 'Campo requerido' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _edadController,
                decoration: const InputDecoration(labelText: 'Edad'),
                keyboardType: TextInputType.number,
                validator: (value) => value!.isEmpty ? 'Campo requerido' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _posicionController,
                decoration: const InputDecoration(labelText: 'Posición'),
                validator: (value) => value!.isEmpty ? 'Campo requerido' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _piernaController,
                decoration: const InputDecoration(labelText: 'Pierna Hábil'),
                validator: (value) => value!.isEmpty ? 'Campo requerido' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _equipoController,
                decoration: const InputDecoration(labelText: 'Equipo'),
                validator: (value) => value!.isEmpty ? 'Campo requerido' : null,
              ),
              const SizedBox(height: 32),
              Consumer<PlayerProvider>(
                builder: (context, provider, child) {
                  if (provider.state == PlayerState.loading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  return ElevatedButton(
                    onPressed: _submitForm,
                    child: const Text('GUARDAR JUGADOR'),
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
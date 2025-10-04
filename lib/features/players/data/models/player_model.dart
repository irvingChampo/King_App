import '../../domain/entities/player.dart';

class PlayerModel extends Player {
  PlayerModel({
    required String id,
    required String nombre,
    required int edad,
    required String posicion,
    required String piernaAbil,
    required String equipo,
  }) : super(id: id, nombre: nombre, edad: edad, posicion: posicion, piernaAbil: piernaAbil, equipo: equipo);

  factory PlayerModel.fromJson(Map<String, dynamic> json) {
    return PlayerModel(
      id: json['_id'],
      nombre: json['nombre'],
      edad: json['edad'],
      posicion: json['posicion'],
      piernaAbil: json['piernaAbil'],
      equipo: json['equipo'],
    );
  }
}

class ExamenModel {
  final int idTicket;
  final int codSer;
  final String nombre;
  final int estado;

  ExamenModel({
    required this.idTicket,
    required this.codSer,
    required this.nombre,
    required this.estado,
  });

  factory ExamenModel.fromJson(Map<String, dynamic> json) {
    return ExamenModel(
      idTicket: json['idTicked'],
      codSer: json['codSer'],
      nombre: json['nomSer'] ?? '',
      estado: json['estado'] ?? 0,
    );
  }

  String get estadoTexto {
    switch (estado) {
      case 0:
        return 'COLA';
      case 1:
        return 'LLAMANDO';
      case 3:
        return 'ATENDIDO';
      case 4:
        return 'EN ESPERA';
      default:
        return 'DESCONOCIDO';
    }
  }
}

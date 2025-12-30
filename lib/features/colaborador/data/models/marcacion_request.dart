class MarcacionRequest {
  final String dni;
  final double latitud;
  final double longitud;
  final double distancia;
  final Map<String, String> dispositivo;

  MarcacionRequest({
    required this.dni,
    required this.latitud,
    required this.longitud,
    required this.distancia,
    required this.dispositivo,
  });

  Map<String, dynamic> toJson() => {
    'dni': dni,
    'latitud': latitud,
    'longitud': longitud,
    'distancia': distancia,
    'dispositivo': dispositivo,
  };
}

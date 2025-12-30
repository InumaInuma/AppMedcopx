class PacienteModel {
  final String nroTic;
  final String nombre;
  final String tipoChequeo;
  final String clinica;

  PacienteModel({
    required this.nroTic,
    required this.nombre,
    required this.tipoChequeo,
    required this.clinica,
  });

  factory PacienteModel.fromJson(Map<String, dynamic> json) {
    return PacienteModel(
      nroTic: json['nroTic'],
      nombre: json['nomper'],
      tipoChequeo: json['desTCh'],
      clinica: json['nomCom'],
    );
  }
}

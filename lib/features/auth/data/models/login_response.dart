class LoginResponse {
  final String message;
  final int status;
  final String token;
  final int rol; // 🔥 NUEVO
  final OrdenDni ordenDni;

  LoginResponse({
    required this.message,
    required this.status,
    required this.token,
    required this.rol,
    required this.ordenDni,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      message: json["message"],
      status: json["status"],
      token: json["token"],
      rol: json["rol"], // 👈 backend lo envía
      ordenDni: OrdenDni.fromJson(json["ordenDni"]),
    );
  }
}

class OrdenDni {
  final int idTicked;
  final String nroTic;
  final String nroDocumento;
  final int codEmp;
  final int codSed;
  final int codTCl;
  final int numOrd;
  final int hasConsent;

  OrdenDni({
    required this.idTicked,
    required this.nroTic,
    required this.nroDocumento,
    required this.codEmp,
    required this.codSed,
    required this.codTCl,
    required this.numOrd,
    required this.hasConsent,
  });

  factory OrdenDni.fromJson(Map<String, dynamic> json) {
    return OrdenDni(
      idTicked: json["idTicked"],
      nroTic: json["nroTic"],
      nroDocumento: json["nroDocumento"],
      codEmp: json["codEmp"],
      codSed: json["codSed"],
      codTCl: json["codTCl"],
      numOrd: json["numOrd"],
      hasConsent: json["hasConsent"],
    );
  }
}

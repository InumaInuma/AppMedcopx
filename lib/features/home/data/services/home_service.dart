import 'package:dio/dio.dart';
import 'package:medcorpx/core/services/secure_storage_service.dart';
import '../models/paciente_model.dart';
import '../models/examen_model.dart';


class HomeService {
  final Dio _dio = Dio(
    BaseOptions(baseUrl: 'https://apihojaderuta.medcorp.pe/api/Examenes'),
    //BaseOptions(baseUrl: 'http://localhost:5106/api/Examenes'),
  );

  Future<PacienteModel> obtenerPaciente(String dni) async {
    final token = await SecureStorageService().getToken();

    final response = await _dio.get(
      '/nroticket/$dni',
      options: Options(headers: {
        'Authorization': 'Bearer $token',
      }),
    );

    return PacienteModel.fromJson(response.data.first);
  }

   /// 🔹 ENDPOINT 1: nroticket/{dni} (NO auth)
  Future<PacienteModel> getPacienteByDni(String dni) async {
    final response = await _dio.get('/nroticket/$dni');

    return PacienteModel.fromJson(response.data.first);
  }

  /// 🔹 ENDPOINT 2: realtimeticket/{idTicket} (AUTH)
  Future<List<ExamenModel>> getExamenesByTicket(int idTicket) async {
    final token = await SecureStorageService().getToken();

    final response = await _dio.get(
      '/realtimeticket/$idTicket',
      options: Options(headers: {
        'Authorization': 'Bearer $token',
      }),
    );

    return (response.data as List)
        .map((e) => ExamenModel.fromJson(e))
        .toList();
  }
}

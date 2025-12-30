import 'package:dio/dio.dart';
import 'package:medcorpx/core/services/secure_storage_service.dart';
import 'package:medcorpx/features/colaborador/data/models/marcacion_request.dart';

class ColaboradorService {
  final Dio _dio = Dio(
    BaseOptions(baseUrl: 'https://apihojaderuta.medcorp.pe/api/Examenes'),
    //BaseOptions(baseUrl: 'http://localhost:5106/api/Examenes'),
  );

  Future<void> registrarIngreso(MarcacionRequest request) async {
    final token = await SecureStorageService().getToken();

    await _dio.post(
      '/marcar-ingreso',
      data: request.toJson(),
      options: Options(headers: {'Authorization': 'Bearer $token'}),
    );
  }
}

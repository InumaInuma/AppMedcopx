import 'package:dio/dio.dart';
import '../services/secure_storage_service.dart';
import 'auth_interceptor.dart';

class DioClient {
  static Dio create(SecureStorageService storage) {
    final dio = Dio(
      BaseOptions(
        baseUrl: 'https://apihojaderuta.medcorp.pe/api/Examenes',
        //baseUrl: 'http://localhost:5106/api/Examenes',
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
      ),
    );

    dio.interceptors.add(AuthInterceptor(storage));

    return dio;
  }
}

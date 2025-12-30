import 'package:dio/dio.dart';
import 'package:medcorpx/core/services/secure_storage_service.dart';

class AuthInterceptor extends Interceptor {
  final SecureStorageService storage;

  AuthInterceptor(this.storage);

  final protectedUrls = [
    '/realtimeticket/',
    '/realtimeruta/',
    '/aceptar-bulk',
    '/cuestionario/completar',
    '/cuestionario/estado/',
  ];

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await storage.getToken();

    final requiresAuth = protectedUrls.any((url) => options.path.contains(url));

    if (token != null && requiresAuth) {
      options.headers['Authorization'] = 'Bearer $token';
      print('🔐 Token adjuntado a ${options.path}');
    }

    handler.next(options);
  }
}

import 'package:dio/dio.dart';
import 'package:medcorpx/features/auth/data/models/login_response.dart';

class AuthService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: "https://apihojaderuta.medcorp.pe/api/",
      //baseUrl: 'http://localhost:5106/api/',
      connectTimeout: Duration(seconds: 10),
      receiveTimeout: Duration(seconds: 10),
    ),
  );

  Future<LoginResponse> loginTicket(String dni) async {
    final response = await _dio.post("Examenes/loginticket/$dni");
    return LoginResponse.fromJson(response.data);
  }


}

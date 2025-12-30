import 'package:flutter_riverpod/legacy.dart';
import 'package:medcorpx/core/services/secure_storage_service.dart';
import 'package:medcorpx/features/auth/data/models/login_response.dart';
import 'package:medcorpx/features/auth/data/services/auth_service.dart';

class AuthState {
  final bool isLoading;
  final LoginResponse? data;
  final String? error;

  AuthState({this.isLoading = false, this.data, this.error});

  AuthState copyWith({bool? isLoading, LoginResponse? data, String? error}) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      data: data ?? this.data,
      error: error,
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  final AuthService service;
  final SecureStorageService storage;

  AuthNotifier(this.service, this.storage) : super(AuthState());

  Future<void> loginTicket(String dni) async {
    if (dni.isEmpty) {
      state = AuthState(error: "Debe ingresar un DNI");
      return;
    }
    try {
      state = state.copyWith(isLoading: true);
      final result = await service.loginTicket(dni);
      // Guardamos el token de forma segura
      // 1️⃣ Guardas token (persistente)
      await storage.saveToken(result.token);
      // 2️⃣ Guardas TODA la respuesta en memoria
      state = AuthState(data: result);
      // Aquí puedes navegar según tus reglas
      // Ejemplo: si login OK -> ir a home

      print("TOKEN 👉 ${result.token}");
      print("Orden dni 👉 ${result.ordenDni.numOrd}");

      // Aquí luego haremos la navegación al home
    } catch (e) {
      state = AuthState(error: "No se pudo conectar. Intente nuevamente.");
    }
  }

  void logout() async {
    await storage.clear();
    state = AuthState();
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>(
  (ref) => AuthNotifier(AuthService(), SecureStorageService()),
);

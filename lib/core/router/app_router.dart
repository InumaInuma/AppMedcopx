import 'package:go_router/go_router.dart';
import 'package:medcorpx/core/services/secure_storage_service.dart';
import 'package:medcorpx/features/colaborador/presentation/screens/home_colaborador_screen.dart';
import 'package:medcorpx/features/home/presentation/screens/home_screen.dart';
import 'package:medcorpx/features/auth/presentation/screens/login_screen.dart';

final appRouter = GoRouter(
  redirect: (context, state) async {
    final storage = SecureStorageService();
    final token = await storage.getToken();

    final location = state.matchedLocation;
    final isLogin = location == '/';

    // 🔓 Público
    if (isLogin) return null;

    // 🔐 Protegido
    if (token == null || token.isEmpty) {
      return '/';
    }

    return null;
  },
  routes: [
    GoRoute(path: '/', builder: (context, state) => const LoginScreen()),
    GoRoute(
      path: '/home-paciente',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/home-colaborador',
      builder: (context, state) => const HomeColaboradorScreen(),
    ),
  ],
);




// final appRouter = GoRouter(
//   redirect: (context, state) async {
//     final storage = SecureStorageService();
//     final token = await storage.getToken();

//     final location = state.matchedLocation;

//     final isLogin = location == '/';
//     final isColaborador = location == '/home-colaborador';

//     // 🔓 Rutas públicas
//     if (isLogin || isColaborador) {
//       return null;
//     }

//     // 🔐 Rutas protegidas
//     if (token == null || token.isEmpty) {
//       return '/';
//     }

//     // Si está logeado y va al login → home
//     if (token.isNotEmpty && isLogin) {
//       return '/home';
//     }

//     return null;
//   },
//   routes: [
//     GoRoute(
//       path: '/',
//       builder: (context, state) => const LoginScreen(),
//     ),
//     GoRoute(
//       path: '/home',
//       builder: (context, state) => const HomeScreen(),
//     ),
//     GoRoute(
//       path: '/home-colaborador',
//       builder: (context, state) => const HomeColaboradorScreen(),
//     ),
//   ],
// );


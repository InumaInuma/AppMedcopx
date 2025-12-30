import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medcorpx/features/colaborador/presentation/providers/location_provider.dart';

class HomeColaboradorScreen extends ConsumerWidget {
  const HomeColaboradorScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final marcacionState = ref.watch(marcacionProvider);

    ref.listen(marcacionProvider, (previous, next) {
      next.whenOrNull(
        error: (error, _) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                error.toString().contains('Fuera de la empresa')
                    ? '❌ Estás fuera del rango de la empresa. No puedes marcar.'
                    : '⚠️ Error al capturar ingreso',
              ),
              backgroundColor: Colors.red,
            ),
          );
        },
        data: (_) {
          if (previous is AsyncLoading) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('✅ Ingreso registrado correctamente'),
                backgroundColor: Colors.green,
              ),
            );
          }
        },
      );
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ingreso Colaborador'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 20),

            const Text(
              'Marcación de Ingreso',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            const Text(
              'Debes encontrarte dentro de las instalaciones de la empresa para registrar tu ingreso.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 40),

            Expanded(
              child: Center(
                child: marcacionState.when(
                  loading: () => const CircularProgressIndicator(),
                  error: (_, __) => const Icon(
                    Icons.location_off,
                    color: Colors.red,
                    size: 80,
                  ),
                  data: (_) => const Icon(
                    Icons.location_on,
                    color: Colors.green,
                    size: 80,
                  ),
                ),
              ),
            ),

            ElevatedButton.icon(
              icon: const Icon(Icons.fingerprint),
              label: const Text(
                'Capturar ingreso',
                style: TextStyle(fontSize: 16),
              ),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: marcacionState is AsyncLoading
                  ? null
                  : () {
                      ref
                          .read(marcacionProvider.notifier)
                          .marcarIngreso(); // 🔐 DNI real
                    },
            ),
          ],
        ),
      ),
    );
  }
}

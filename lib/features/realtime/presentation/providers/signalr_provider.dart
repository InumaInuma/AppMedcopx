import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medcorpx/features/home/presentation/providers/examenes_provider.dart';
import 'package:medcorpx/features/realtime/data/services/signalr_service.dart';

final signalRProvider = Provider<SignalRService>((ref) {
  final signalR = SignalRService();

  // 🔒 SOLO UNA VEZ
  Future.microtask(() async {
    await signalR.start();
  });

  signalR.onExamenesUpdated((data) {
    ref.read(examenesProvider.notifier).actualizarDesdeSignalR(data);
  });

  ref.onDispose(() {
    signalR.stop();
  });

  return signalR;
});

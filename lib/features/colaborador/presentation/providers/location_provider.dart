import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:medcorpx/features/auth/application/providers/auth_provider.dart';
//import 'package:geolocator/geolocator.dart';
import 'package:medcorpx/features/colaborador/data/models/marcacion_request.dart';
import 'package:medcorpx/features/colaborador/data/services/colaborador_service.dart';
import 'package:medcorpx/features/colaborador/data/services/device_service.dart';
import '../../data/services/location_service.dart';

class MarcacionNotifier extends StateNotifier<AsyncValue<void>> {
  final LocationService location;
  final DeviceService device;
  final ColaboradorService api;
  final Ref ref;

  MarcacionNotifier(this.ref, this.location, this.device, this.api)
    : super(const AsyncData(null));

  Future<void> marcarIngreso() async {
    state = const AsyncLoading();
    final auth = ref.read(authProvider);
    final dni = auth.data?.ordenDni.nroDocumento;

    if (dni == null) {
      state = AsyncError('Sesión inválida', StackTrace.current);
      return;
    }

    try {
      final position = await location.getCurrentPosition();
      final inside = location.isInsideCompany(position);

      if (!inside) {
        throw Exception('Fuera de la empresa');
      }

      final distance = location.getDistance(position);
      final deviceInfo = await device.getDeviceInfo();

      final request = MarcacionRequest(
        dni: dni,
        latitud: position.latitude,
        longitud: position.longitude,
        distancia: distance,
        dispositivo: deviceInfo,
      );

      await api.registrarIngreso(request);
      state = const AsyncData(null);
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
    }
  }
}

final marcacionProvider =
    StateNotifierProvider<MarcacionNotifier, AsyncValue<void>>(
      (ref) => MarcacionNotifier(
        ref,
        LocationService(),
        DeviceService(),
        ColaboradorService(),
      ),
    );


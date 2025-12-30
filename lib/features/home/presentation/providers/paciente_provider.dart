import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/paciente_model.dart';
import '../../data/services/home_service.dart';

class PacienteNotifier extends Notifier<AsyncValue<PacienteModel>> {
  final _service = HomeService();

  @override
  AsyncValue<PacienteModel> build() => const AsyncLoading();

  Future<void> cargarPaciente(String dni) async {
    try {
      final data = await _service.getPacienteByDni(dni);
      state = AsyncData(data);
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
    }
  }
}

final pacienteProvider =
    NotifierProvider<PacienteNotifier, AsyncValue<PacienteModel>>(
      PacienteNotifier.new,
    );

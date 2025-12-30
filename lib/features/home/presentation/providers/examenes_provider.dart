import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medcorpx/features/home/data/models/examen_model.dart';
import 'package:medcorpx/features/home/data/services/home_service.dart';

class ExamenesNotifier extends Notifier<List<ExamenModel>> {
  final _service = HomeService();

  @override
  List<ExamenModel> build() => [];

  Future<void> cargarExamenes(int idTicked) async {
    final data = await _service.getExamenesByTicket(idTicked);
    state = data.where((e) => e.codSer == 6).toList();
  }

  // 🔥 ESTE ES EL QUE USA SIGNALR
  void actualizarDesdeSignalR(List<dynamic> data) {
    state = data
        .map((e) => ExamenModel.fromJson(e))
        .where((e) => e.codSer == 6)
        .toList();
  }
}

final examenesProvider = NotifierProvider<ExamenesNotifier, List<ExamenModel>>(
  ExamenesNotifier.new,
);

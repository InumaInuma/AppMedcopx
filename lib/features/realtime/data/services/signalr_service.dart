import 'package:signalr_netcore/signalr_client.dart';
import 'package:medcorpx/core/services/secure_storage_service.dart';

class SignalRService {
  HubConnection? _connection;
  bool _initialized = false;
  bool _starting = false;

  final List<Map<String, int>> _pendingGroups = [];

  Future<void> start() async {
    if (_initialized || _starting) return;
    _starting = true;

    final token = await SecureStorageService().getToken();
    if (token == null) {
      _starting = false;
      throw Exception('Token no encontrado');
    }

    _connection = HubConnectionBuilder()
        .withUrl(
          //'https://apihojaderuta.medcorp.pe/hubs/examenes',
          'http://localhost:5106/hubs/examenes',
          options: HttpConnectionOptions(
            accessTokenFactory: () async => token,
            transport: HttpTransportType.LongPolling,
          ),
        )
        .withAutomaticReconnect()
        .build();

    // ✅ FIRMA CORRECTA (DART)
    _connection!.onclose(({error}) {
      print('🔌 SignalR cerrado: $error');
      _initialized = false;
    });

    // ✅ FIRMA CORRECTA (DART)
    _connection!.onreconnected(({connectionId}) {
      print('🔁 Reconectado: $connectionId');
      for (final g in _pendingGroups) {
        _connection!.invoke(
          'JoinOrderGroup',
          args: [g['codEmp']!, g['codSed']!, g['codTCl']!, g['numOrd']!],
        );
      }
    });

    await _connection!.start();

    _initialized = true;
    _starting = false;

    print('✅ SignalR conectado State=${_connection!.state}');
  }

  // 📡 EXÁMENES
  void onExamenesUpdated(void Function(List<dynamic>) callback) {
    _connection?.on('ExamenesActualizados', (arguments) {
      if (arguments == null || arguments.isEmpty) return;
      callback(arguments[0] as List<dynamic>);
    });
  }

  Future<void> joinTicketGroup(int idTicket) async {
    if (_connection?.state == HubConnectionState.Connected) {
      await _connection!.invoke('JoinTicketGroup', args: [idTicket]);
      print('🎫 Unido a ticket-$idTicket');
    }
  }

  Future<void> stop() async {
    await _connection?.stop();
    _initialized = false;
    _starting = false;
  }
}

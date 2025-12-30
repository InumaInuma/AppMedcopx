import 'package:geolocator/geolocator.dart';

const double EMPRESA_LAT = -12.0800725;
const double EMPRESA_LNG = -77.0341165;
const double RADIO_PERMITIDO_METROS = 20; // 100 metros

class LocationService {
  Future<Position> getCurrentPosition() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception('GPS deshabilitado');
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception('Permisos de ubicación denegados');
    }

    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }

  bool isInsideCompany(Position pos) {
    final distance = Geolocator.distanceBetween(
      EMPRESA_LAT,
      EMPRESA_LNG,
      pos.latitude,
      pos.longitude,
    );

    return distance <= RADIO_PERMITIDO_METROS;
  }

  getDistance(Position position) {}
}

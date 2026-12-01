import 'package:latlong2/latlong.dart';

class Mosque {
  const Mosque({
    required this.name,
    required this.address,
    required this.coordinate,
    required this.description,
  });

  final String name;
  final String address;
  final LatLng coordinate;
  final String description;
}

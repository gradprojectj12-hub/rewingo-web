class Machine {
  final String id;
  final String name;
  final double latitude;
  final double longitude;
  final String address;
  final MachineStatus status;
  final double? distance; // in kilometers

  const Machine({
    required this.id,
    required this.name,
    required this.latitude,
    required this.longitude,
    required this.address,
    required this.status,
    this.distance,
  });
}

enum MachineStatus {
  working,
  maintenance,
  outOfService,
}

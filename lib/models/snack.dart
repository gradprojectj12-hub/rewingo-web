class Snack {
  final String id;
  final String name;
  final int pointsCost;
  final String imageUrl;

  Snack({
    required this.id,
    required this.name,
    required this.pointsCost,
    this.imageUrl = '',
  });
}

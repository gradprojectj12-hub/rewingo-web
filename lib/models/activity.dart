class Activity {
  final String id;
  final String userId;
  final ActivityType type;
  final String title;
  final String subtitle;
  final int points;
  final DateTime timestamp;
  final Map<String, dynamic>? metadata;

  Activity({
    required this.id,
    required this.userId,
    required this.type,
    required this.title,
    required this.subtitle,
    required this.points,
    required this.timestamp,
    this.metadata,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'type': type.name,
      'title': title,
      'subtitle': subtitle,
      'points': points,
      'timestamp': timestamp.toIso8601String(),
      'metadata': metadata,
    };
  }

  factory Activity.fromJson(Map<String, dynamic> json) {
    return Activity(
      id: json['id'] as String,
      userId: json['userId'] as String,
      type: ActivityType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => ActivityType.recycling,
      ),
      title: json['title'] as String,
      subtitle: json['subtitle'] as String,
      points: json['points'] as int,
      timestamp: DateTime.parse(json['timestamp'] as String),
      metadata: json['metadata'] as Map<String, dynamic>?,
    );
  }

}

enum ActivityType {
  recycling,
  redemption,
}

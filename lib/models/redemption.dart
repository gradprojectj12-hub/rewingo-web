class Redemption {
  final String id;
  final String userId;
  final String snackId;
  final String snackName;
  final int pointsSpent;
  final DateTime timestamp;
  final RedemptionStatus status;

  Redemption({
    required this.id,
    required this.userId,
    required this.snackId,
    required this.snackName,
    required this.pointsSpent,
    required this.timestamp,
    this.status = RedemptionStatus.completed,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'snackId': snackId,
      'snackName': snackName,
      'pointsSpent': pointsSpent,
      'timestamp': timestamp.toIso8601String(),
      'status': status.name,
    };
  }

  factory Redemption.fromJson(Map<String, dynamic> json) {
    return Redemption(
      id: json['id'] as String,
      userId: json['userId'] as String,
      snackId: json['snackId'] as String,
      snackName: json['snackName'] as String,
      pointsSpent: json['pointsSpent'] as int,
      timestamp: DateTime.parse(json['timestamp'] as String),
      status: RedemptionStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => RedemptionStatus.completed,
      ),
    );
  }

}

enum RedemptionStatus {
  completed,
  cancelled,
  pending,
}

class Session {
  final String id;
  final String userId;
  final String machineQR;
  final SessionMode mode;
  final SessionStatus status;
  final int pointsEarned;
  final DateTime startedAt;
  final DateTime? endedAt;

  Session({
    required this.id,
    required this.userId,
    required this.machineQR,
    required this.mode,
    required this.status,
    required this.pointsEarned,
    required this.startedAt,
    this.endedAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'machineQR': machineQR,
      'mode': mode.name,
      'status': status.name,
      'pointsEarned': pointsEarned,
      'startedAt': startedAt.toIso8601String(),
      'endedAt': endedAt?.toIso8601String(),
    };
  }

  factory Session.fromJson(Map<String, dynamic> json) {
    return Session(
      id: json['id'] as String,
      userId: json['userId'] as String,
      machineQR: json['machineQR'] as String,
      mode: SessionMode.values.firstWhere(
        (e) => e.name == json['mode'],
        orElse: () => SessionMode.recycling,
      ),
      status: SessionStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => SessionStatus.active,
      ),
      pointsEarned: json['pointsEarned'] as int,
      startedAt: DateTime.parse(json['startedAt'] as String),
      endedAt: json['endedAt'] != null
          ? DateTime.parse(json['endedAt'] as String)
          : null,
    );
  }

}

enum SessionMode {
  recycling,
  vending,
}

enum SessionStatus {
  active,
  completed,
  cancelled,
}

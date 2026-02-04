class PointsTransaction {
  final String id;
  final String userId;
  final int amount;
  final TransactionType type;
  final TransactionSource source;
  final String? sessionId;
  final String? redemptionId;
  final DateTime timestamp;

  PointsTransaction({
    required this.id,
    required this.userId,
    required this.amount,
    required this.type,
    required this.source,
    this.sessionId,
    this.redemptionId,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'amount': amount,
      'type': type.name,
      'source': source.name,
      'sessionId': sessionId,
      'redemptionId': redemptionId,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  factory PointsTransaction.fromJson(Map<String, dynamic> json) {
    return PointsTransaction(
      id: json['id'] as String,
      userId: json['userId'] as String,
      amount: json['amount'] as int,
      type: TransactionType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => TransactionType.earned,
      ),
      source: TransactionSource.values.firstWhere(
        (e) => e.name == json['source'],
        orElse: () => TransactionSource.recyclingSession,
      ),
      sessionId: json['sessionId'] as String?,
      redemptionId: json['redemptionId'] as String?,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

}

enum TransactionType {
  earned,
  spent,
}

enum TransactionSource {
  recyclingSession,
  redemption,
  bonus,
  referral,
  admin,
}

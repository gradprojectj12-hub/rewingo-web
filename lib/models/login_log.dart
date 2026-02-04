class LoginLog {
  factory LoginLog.fromSupabase(Map<String, dynamic> json) {
    return LoginLog(
      id: json['id']?.toString() ?? '',
      userId: json['user_id'] as String,
      email: json['email'] as String,
      userName: json['user_name'] as String,
      timestamp: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : DateTime.now(),
      deviceInfo: json['device_info'] as String?,
    );
  }

  final String id;
  final String userId;
  final String email;
  final String userName;
  final DateTime timestamp;
  final String? deviceInfo;
  final String? ipAddress;

  LoginLog({
    required this.id,
    required this.userId,
    required this.email,
    required this.userName,
    required this.timestamp,
    this.deviceInfo,
    this.ipAddress,
  });

}

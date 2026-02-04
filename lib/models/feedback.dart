class FeedbackItem {
  final String id;
  final String userId;
  final String userName;
  final String email;
  final String message;
  final int rating; // 1-5 stars
  final DateTime createdAt;
  final bool isResolved;

  FeedbackItem({
    required this.id,
    required this.userId,
    required this.userName,
    required this.email,
    required this.message,
    required this.rating,
    required this.createdAt,
    this.isResolved = false,
  });

}

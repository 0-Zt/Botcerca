class ReviewModel {
  final String id;
  final String userName;
  final String userInitials;
  final int rating;
  final String comment;
  final String timeAgo;
  final int helpfulCount;

  const ReviewModel({
    required this.id,
    required this.userName,
    required this.userInitials,
    required this.rating,
    required this.comment,
    required this.timeAgo,
    required this.helpfulCount,
  });
}

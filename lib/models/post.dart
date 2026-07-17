class Post {
  final String title;
  final String caption;
  final String productName;
  final String profileName;
  final String community;
  final String recommendation;
  final int imageIndex;

  const Post({
    required this.title,
    required this.caption,
    required this.productName,
    required this.profileName,
    required this.community,
    required this.recommendation,
    this.imageIndex = 0,
  });
}

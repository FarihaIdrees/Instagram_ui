class PostModel {
  final String username;
  final String location;
  final String mediaUrl;
  final bool isVideo;
  final String profileImage;
  final String caption;
  final int Likes;

  PostModel({
    required this.username,
    required this.location,
    required this.mediaUrl,
    required this.isVideo,
    required this.profileImage,
    required this.caption,
    required this.Likes,
  });
}

class PostModel {
  final String id;
  final String userId;
  final String userName;
  final String title;
  final String subtitle;
  final String stats;
  final String? imageUrl;
  final int likes;
  final bool isLiked;
  final DateTime createdAt;

  const PostModel({
    required this.id,
    required this.userId,
    required this.userName,
    required this.title,
    required this.subtitle,
    required this.stats,
    this.imageUrl,
    required this.likes,
    required this.isLiked,
    required this.createdAt,
  });

  PostModel copyWith({
    String? id,
    String? userId,
    String? userName,
    String? title,
    String? subtitle,
    String? stats,
    String? imageUrl,
    int? likes,
    bool? isLiked,
    DateTime? createdAt,
  }) {
    return PostModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      stats: stats ?? this.stats,
      imageUrl: imageUrl ?? this.imageUrl,
      likes: likes ?? this.likes,
      isLiked: isLiked ?? this.isLiked,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

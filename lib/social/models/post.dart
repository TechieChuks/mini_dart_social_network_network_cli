import 'comment.dart';

class Post {
  final String id;
  final String content;
  final DateTime date;
  int likes;
  List<Comment> comments = [];

  Post({
    required this.id,
    required this.content,
    DateTime? date,
    this.likes = 0,
  }) : date = date ?? DateTime.now();

  Map<String, dynamic> toJson() => {
    'id': id,
    'content': content,
    'date': date.toIso8601String(),
    'likes': likes,
    'comments': comments.map((c) => c.toJson()).toList(),
  };

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
        id: json['id'],
        content: json['content'],
        date: DateTime.parse(json['date']),
        likes: json['likes'] ?? 0,
      )
      ..comments =
          (json['comments'] as List<dynamic>?)
              ?.map((c) => Comment.fromJson(c))
              .toList() ??
          [];
  }
}

class Comment {
  final String username;
  final String content;
  final DateTime date;

  Comment({required this.username, required this.content, DateTime? date})
    : date = date ?? DateTime.now();

  Map<String, dynamic> toJson() => {
    'username': username,
    'content': content,
    'date': date.toIso8601String(),
  };

  factory Comment.fromJson(Map<String, dynamic> json) => Comment(
    username: json['username'],
    content: json['content'],
    date: DateTime.parse(json['date']),
  );
}

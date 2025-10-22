import 'post.dart';

class User {
  final String username;
  final String password;
  List<Post> posts = [];

  User({required this.username, required this.password});

  Map<String, dynamic> toJson() => {
    'username': username,
    'password': password,
    'posts': posts.map((p) => p.toJson()).toList(),
  };

  factory User.fromJson(Map<String, dynamic> json) {
    return User(username: json['username'], password: json['password'])
      ..posts =
          (json['posts'] as List<dynamic>?)
              ?.map((p) => Post.fromJson(p))
              .toList() ??
          [];
  }
}

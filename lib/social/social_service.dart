import '../utils/secure_storage.dart';
import 'models/user.dart';
import 'models/post.dart';
import 'models/comment.dart';
import 'dart:math';

class SocialService {
  final SecureStorage storage;
  Map<String, User> _users = {};
  final random = Random();

  SocialService(this.storage);

  Future<void> loadUsers() async {
    final data = await storage.read();
    _users = data.map((k, v) => MapEntry(k, User.fromJson(v)));
  }

  Future<void> saveUsers() async {
    final data = _users.map((k, v) => MapEntry(k, v.toJson()));
    await storage.write(data);
  }

  Future<bool> register(String username, String password) async {
    if (_users.containsKey(username)) return false;
    _users[username] = User(username: username, password: password);
    await saveUsers();
    return true;
  }

  User? login(String username, String password) {
    final user = _users[username];
    if (user != null && user.password == password) return user;
    return null;
  }

  Future<Post> createPost(User user, String content) async {
    final post = Post(id: random.nextInt(100000).toString(), content: content);
    user.posts.add(post);
    await saveUsers();
    return post;
  }

  Future<void> likePost(Post post) async {
    post.likes += 1;
    await saveUsers();
  }

  Future<Comment> commentPost(
    Post post,
    String username,
    String content,
  ) async {
    final comment = Comment(username: username, content: content);
    post.comments.add(comment);
    await saveUsers();
    return comment;
  }

  List<Post> getFeed() {
    return _users.values.expand((u) => u.posts).toList()
      ..sort((a, b) => b.date.compareTo(a.date));
  }
}

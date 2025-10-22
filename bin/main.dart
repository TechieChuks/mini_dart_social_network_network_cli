import 'dart:io';
import 'package:mini_social_network_cli/social/social_service.dart';
import 'package:mini_social_network_cli/utils/secure_storage.dart';
import 'package:mini_social_network_cli/utils/ansi_colors.dart';
import 'package:mini_social_network_cli/social/models/post.dart';

void main() async {
  final storage = SecureStorage()..filePath = 'data/users.json';
  final service = SocialService(storage);
  await service.loadUsers();

  print(AnsiColor.color('=== Mini Social Network CLI ===', AnsiColor.blue));

  stdout.write('Enter username: ');
  final username = stdin.readLineSync()!;
  stdout.write('Enter password: ');
  final password = stdin.readLineSync()!;

  var user = service.login(username, password);
  if (user == null) {
    print(
      AnsiColor.color(
        'User not found. Creating new account...',
        AnsiColor.yellow,
      ),
    );
    await service.register(username, password);
    user = service.login(username, password)!;
  }

  bool running = true;
  while (running) {
    print('''\nSelect action:
1. Create Post
2. View Feed
3. Like Post
4. Comment on Post
5. Exit''');

    stdout.write('Choice: ');
    final choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        stdout.write('Enter content: ');
        final content = stdin.readLineSync()!;
        final post = await service.createPost(user, content);
        print(
          AnsiColor.color('Post created with ID ${post.id}', AnsiColor.green),
        );
        break;

      case '2':
        final feed = service.getFeed();
        if (feed.isEmpty) {
          print(AnsiColor.color('No posts yet.', AnsiColor.yellow));
        } else {
          for (var post in feed) {
            print('${post.id}: ${post.content} (Likes: ${post.likes})');
            for (var comment in post.comments) {
              print('  - ${comment.username}: ${comment.content}');
            }
          }
        }
        break;

      case '3':
        stdout.write('Enter Post ID to like: ');
        final postId = stdin.readLineSync()!;
        Post? post = service
            .getFeed()
            .where((p) => p.id == postId)
            .cast<Post?>()
            .firstOrNull;
        // Alternate null-safe fallback if firstOrNull isn't available:
        // Post? post = service.getFeed().firstWhereOrNull((p) => p.id == postId);

        if (post != null) {
          await service.likePost(post);
          print(AnsiColor.color('Post liked!', AnsiColor.green));
        } else {
          print(AnsiColor.color('Post not found.', AnsiColor.red));
        }
        break;

      case '4':
        stdout.write('Enter Post ID to comment: ');
        final commentPostId = stdin.readLineSync()!;
        Post? post = service
            .getFeed()
            .where((p) => p.id == commentPostId)
            .cast<Post?>()
            .firstOrNull;
        // Or replace with:
        // Post? post = service.getFeed().firstWhereOrNull((p) => p.id == commentPostId);

        if (post != null) {
          stdout.write('Enter comment: ');
          final content = stdin.readLineSync()!;
          await service.commentPost(post, user.username, content);
          print(AnsiColor.color('Comment added!', AnsiColor.green));
        } else {
          print(AnsiColor.color('Post not found.', AnsiColor.red));
        }
        break;

      case '5':
        running = false;
        break;

      default:
        print(AnsiColor.color('Invalid choice.', AnsiColor.red));
    }
  }

  print(AnsiColor.color('Goodbye!', AnsiColor.blue));
}

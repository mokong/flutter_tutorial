import 'dart:convert';
import 'dart:math';

import 'package:http/http.dart' as http;
import 'package:provider_architectrue/core/models/comment.dart';
import 'package:provider_architectrue/core/models/post.dart';
import 'package:provider_architectrue/core/models/user.dart';

class Api {
  static const endpoint = 'https://jsonplaceholder.typicode.com';

  var client = new http.Client();

  Future<User?> getUserProfile(int? userId) async {
    if (userId == null) {
      return null;
    }
    var response = await client.get(Uri.parse('$endpoint/users/$userId'));
    return User.fromJson(json.decode(response.body));
  }

  Future<List<Post>> getPostsForUser(int userId) async {
    var posts = <Post>[];
    var response = await client.get(
      Uri.parse('$endpoint/posts?userId=$userId'),
    );
    var parsed = json.decode(response.body) as List<dynamic>;
    for (var post in parsed) {
      posts.add(Post.fromJson(post));
    }
    return posts;
  }

  Future<List<Comment>> getCommentsForPost(int postId) async {
    var comments = <Comment>[];
    var response = await client.get(
      Uri.parse('$endpoint/comments?postId=$postId'),
    );
    var parsed = json.decode(response.body) as List<dynamic>;
    for (var comment in parsed) {
      comments.add(Comment.fromJson(comment));
    }
    return comments;
  }
}

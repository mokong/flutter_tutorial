import 'dart:async';

import 'package:provider_architectrue/core/models/post.dart';
import 'package:provider_architectrue/core/services/api.dart';
import 'package:provider_architectrue/core/services/posts_service.dart';
import 'package:provider_architectrue/core/viewmodels/base_model.dart';
import 'package:provider_architectrue/core/viewmodels/viewstate.dart';
import 'package:provider_architectrue/locator.dart';

class HomeModel extends BaseModel {
  final PostsService _postsService = locator<PostsService>();
  List<Post> get posts => _postsService.posts;

  Future<void> getPosts(int userId) async {
    setState(ViewState.Busy);
    await _postsService.getPostsForUser(userId);
    setState(ViewState.Idle);
  }
}

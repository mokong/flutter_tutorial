import 'package:provider_architectrue/core/models/comment.dart';
import 'package:provider_architectrue/core/services/api.dart';
import 'package:provider_architectrue/core/viewmodels/base_model.dart';
import 'package:provider_architectrue/core/viewmodels/viewstate.dart';
import 'package:provider_architectrue/locator.dart';

class CommentsModel extends BaseModel {
  final Api _api = locator<Api>();
  List<Comment> comments = [];
  Future fetchComments(int postId) async {
    setState(ViewState.Busy);
    comments = await _api.getCommentsForPost(postId);
    setState(ViewState.Idle);
  }
}

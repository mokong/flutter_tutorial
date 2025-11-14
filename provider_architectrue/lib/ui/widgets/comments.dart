import 'package:flutter/material.dart';
import 'package:provider_architectrue/core/models/comment.dart';
import 'package:provider_architectrue/core/viewmodels/comments_model.dart';
import 'package:provider_architectrue/core/viewmodels/viewstate.dart';
import 'package:provider_architectrue/ui/shared/app_colors.dart';
import 'package:provider_architectrue/ui/shared/ui_helpers.dart';
import 'package:provider_architectrue/ui/views/base_view.dart';

class Comments extends StatelessWidget {
  final int postId;
  const Comments({super.key, required this.postId});

  @override
  Widget build(BuildContext context) {
    return BaseView<CommentsModel>(
      onModelReady: (model) => model.fetchComments(postId),
      builder: (context, model, child) => model.state == ViewState.Busy
          ? Center(child: CircularProgressIndicator())
          : Expanded(
              child: ListView(
                children: model.comments
                    .map((comment) => CommentItem(comment: comment))
                    .toList(),
              ),
            ),
    );
  }
}

class CommentItem extends StatelessWidget {
  final Comment comment;
  const CommentItem({super.key, required this.comment});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      margin: EdgeInsets.symmetric(vertical: 10.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.0),
        color: commentColor,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(comment.name, style: TextStyle(fontWeight: FontWeight.bold)),
          UiHelpers.verticalSpaceSmall(),
          Text(comment.body),
        ],
      ),
    );
  }
}

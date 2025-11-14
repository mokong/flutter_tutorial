import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_architectrue/core/models/post.dart';
import 'package:provider_architectrue/core/models/user.dart';
import 'package:provider_architectrue/ui/shared/app_colors.dart';
import 'package:provider_architectrue/ui/shared/text_styles.dart';
import 'package:provider_architectrue/ui/shared/ui_helpers.dart';
import 'package:provider_architectrue/ui/widgets/comments.dart';
import 'package:provider_architectrue/ui/widgets/like_button.dart';

class PostView extends StatelessWidget {
  final Post post;
  const PostView({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UiHelpers.verticalSpaceLarge(),
            Text(post.title, style: headerStyle),
            Text(
              'by ${Provider.of<User>(context).name}',
              style: TextStyle(fontSize: 9.0),
            ),
            UiHelpers.verticalSpaceMedium(),
            Text(post.body),
            LikeButton(postId: post.id),
            Comments(postId: post.id),
          ],
        ),
      ),
    );
  }
}

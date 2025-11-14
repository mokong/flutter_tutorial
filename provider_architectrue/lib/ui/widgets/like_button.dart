import 'package:flutter/material.dart';
import 'package:provider_architectrue/core/viewmodels/like_model.dart';
import 'package:provider_architectrue/ui/views/base_view.dart';

class LikeButton extends StatelessWidget {
  final int postId;
  const LikeButton({super.key, required this.postId});

  @override
  Widget build(BuildContext context) {
    return BaseView<LikeButtonModel>(
      builder: (context, model, child) {
        return Row(
          children: [
            MaterialButton(
              onPressed: () {
                model.increaseLikes(postId);
              },
              color: Colors.white,
              child: Icon(Icons.thumb_up),
            ),
          ],
        );
      },
    );
  }
}

import 'package:facebook_app/features/posts/presentation/widget/comment_text_field.dart';
import 'package:facebook_app/features/posts/presentation/widget/comments_list.dart';
import 'package:flutter/material.dart';

class CommentScreen extends StatelessWidget {
  final String postId;
  const CommentScreen({super.key, required this.postId});
  static const routeName = '/comments';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Comment screen"),
      ),
      body: Column(
        children: [
          // comment list
          CommentsList(postId: postId),
          //commnet text field
          CommentTextField(postId: postId),
        ],
      ),
    );
  }
}

import 'package:facebook_app/core/screens/error_screen.dart';
import 'package:facebook_app/core/screens/loading_screen.dart';
import 'package:facebook_app/features/posts/presentation/widget/comment_tile.dart';
import 'package:facebook_app/features/posts/providers/get_all_comments_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CommentsList extends ConsumerWidget {
  final String postId;
  const CommentsList({
    super.key,
    required this.postId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final comments = ref.watch(getAllCommentsProvider(postId));
    return Expanded(
      child: comments.when(
        data: (commentList) {
          return ListView.builder(
            itemCount: commentList.length,
            itemBuilder: (context, index) {
              final comment = commentList.elementAt(index);
              return CommentTile(comment: comment);
            },
          );
        },
        error: (error, stackTrace) {
          return ErrorScreen(error: error.toString());
        },
        loading: () {
          return const Loader();
        },
      ),
    );
  }
}

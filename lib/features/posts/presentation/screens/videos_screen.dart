import 'package:facebook_app/core/screens/error_screen.dart';
import 'package:facebook_app/core/screens/loading_screen.dart';
import 'package:facebook_app/features/posts/presentation/widget/post_tile.dart';
import 'package:facebook_app/features/posts/providers/get_all_video_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class VideosScreen extends ConsumerWidget {
  const VideosScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final posts = ref.watch(getAllVideosProvider);

    return posts.when(
      data: (postsList) {
        return ListView.separated(
          itemCount: postsList.length,
          separatorBuilder: (context, index) {
            return const SizedBox(height: 8);
          },
          itemBuilder: (context, index) {
            final post = postsList.elementAt(index);
            return PostTile(
              post: post,
            );
          },
        );
      },
      error: (error, stackTrace) {
        return ErrorScreen(error: error.toString());
      },
      loading: () {
        return const Loader();
      },
    );
  }
}

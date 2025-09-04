import 'package:facebook_app/core/screens/error_screen.dart';
import 'package:facebook_app/core/screens/loading_screen.dart';
import 'package:facebook_app/features/posts/presentation/widget/make_post_widget.dart';
import 'package:facebook_app/features/posts/presentation/widget/post_tile.dart';
import 'package:facebook_app/features/posts/providers/get_all_posts_providers.dart';
import 'package:facebook_app/features/story/presentations/screens/stories_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PostScreen extends StatelessWidget {
  const PostScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        FeedMakePostWidget(),
        //stories view
        SliverToBoxAdapter(
          child: const SizedBox(
            height: 8,
          ),
        ),
        StoriesView(),
        SliverToBoxAdapter(
          child: const SizedBox(
            height: 8,
          ),
        ),

        //dsiplay list posts
        PostsList(),
      ],
    );
  }
}

class PostsList extends ConsumerWidget {
  const PostsList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final posts = ref.watch(getAllPostsProviders);

    return posts.when(
      data: (postsList) {
        return SliverList.separated(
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
        return SliverToBoxAdapter(
          child: ErrorScreen(error: error.toString()),
        );
      },
      loading: () {
        return const SliverToBoxAdapter(
          child: Loader(),
        );
      },
    );
  }
}

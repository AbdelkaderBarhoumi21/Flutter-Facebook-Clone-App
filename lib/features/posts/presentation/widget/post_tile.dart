import 'package:facebook_app/core/constants/app_colors.dart';
import 'package:facebook_app/core/widgets/post_info_tile.dart';
import 'package:facebook_app/features/posts/models/post.dart';
import 'package:facebook_app/features/posts/presentation/screens/comment_screen.dart';
import 'package:facebook_app/features/posts/presentation/widget/icon_text_button.dart';
import 'package:facebook_app/features/posts/presentation/widget/post_image_video_view.dart';
import 'package:facebook_app/features/posts/presentation/widget/round_like_icon.dart';
import 'package:facebook_app/features/posts/providers/post_providers.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class PostTile extends ConsumerWidget {
  final Post post;
  const PostTile({
    super.key,
    required this.post,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //post header
          PostInfoTile(
            datePublished: post.createdAt,
            userId: post.posterId,
          ),
          // post text
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 5,
            ),
            child: Text(post.content),
          ),
          // post vide or image
          postImagevideoview(
            filetype: post.postType,
            fileUrl: post.fileUrl,
          ),
          //post stats and buttons
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 12,
            ),
            child: Column(
              children: [
                // post stats
                PostStats(like: post.likes),
                const Divider(),
                PostButtons(post: post)
              ],
            ),
          )
        ],
      ),
    );
  }
}

class PostButtons extends ConsumerWidget {
  final Post post;
  const PostButtons({
    super.key,
    required this.post,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLiked =
        post.postId.contains(FirebaseAuth.instance.currentUser!.uid);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        IconTextbutton(
          icon: isLiked
              ? FontAwesomeIcons.solidThumbsUp
              : FontAwesomeIcons.thumbsUp,
          color: isLiked ? AppColors.blackColor : AppColors.blackColor,
          label: 'Like',
          onPressed: () {
            ref
                .read(postsProvider)
                .likeDislikePost(postId: post.postId, likes: post.likes);
          },
        ),
        IconTextbutton(
          icon: FontAwesomeIcons.solidMessage,
          label: 'Comment',
          onPressed: () {
            Navigator.of(context).pushNamed(
              CommentScreen.routeName,
              arguments: post.postId,
            );
          },
        ),
        const IconTextbutton(
          icon: FontAwesomeIcons.share,
          label: 'Share',
        ),
      ],
    );
  }
}

class PostStats extends StatelessWidget {
  final List<String> like;
  const PostStats({
    super.key,
    required this.like,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        const RoundLikeIcon(),
        const SizedBox(width: 5),
        Text('${like.length}'),
      ],
    );
  }
}

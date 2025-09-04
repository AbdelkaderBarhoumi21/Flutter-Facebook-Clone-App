import 'package:facebook_app/core/constants/app_colors.dart';
import 'package:facebook_app/features/chat/models/message.dart';
import 'package:facebook_app/features/posts/presentation/widget/post_image_video_view.dart';
import 'package:flutter/material.dart';

class MessageContents extends StatelessWidget {
  final Message message;
  final bool isSentMessage;
  const MessageContents({
    super.key,
    required this.message,
    this.isSentMessage = false,
  });

  @override
  Widget build(BuildContext context) {
    if (message.messageType == 'text') {
      return Text(
        message.message,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: isSentMessage ? AppColors.whiteColor : AppColors.blackColor,
        ),
      );
    } else {
      return postImagevideoview(
        fileUrl: message.message,
        filetype: message.messageType,
      );
    }
  }
}

// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:io';

import 'package:facebook_app/features/posts/presentation/widget/video_view.dart';
import 'package:flutter/material.dart';

class Imagevideoview extends StatelessWidget {
  final String filetype;
  final File file;
  const Imagevideoview({
    Key? key,
    required this.filetype,
    required this.file,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (filetype == "image") {
      return Image.file(file);
    } else {
      return videoView(
        video: file,
      );
    }
  }
}

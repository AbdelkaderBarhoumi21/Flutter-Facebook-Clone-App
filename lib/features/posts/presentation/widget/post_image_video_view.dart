// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:facebook_app/features/posts/presentation/widget/newtork_videoi_view.dart';
import 'package:flutter/material.dart';

class postImagevideoview extends StatelessWidget {
  final String filetype;
  final String fileUrl;
  const postImagevideoview({
    Key? key,
    required this.filetype,
    required this.fileUrl,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (filetype == "image") {
      return Image.network(fileUrl);
    } else {
      return NetworkvideoView(videoUrl: fileUrl);
    }
  }
}

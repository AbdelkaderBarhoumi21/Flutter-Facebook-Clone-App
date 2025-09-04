// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:io';

import 'package:facebook_app/core/utils/utils.dart';
import 'package:facebook_app/core/widgets/round_button.dart';
import 'package:facebook_app/features/posts/presentation/widget/image_video_view.dart';
import 'package:facebook_app/features/posts/providers/post_providers.dart';
import 'package:flutter/material.dart';

import 'package:facebook_app/core/constants/app_colors.dart';
import 'package:facebook_app/core/constants/constants.dart';
import 'package:facebook_app/features/posts/presentation/widget/profile_info.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CreatePostScreen extends ConsumerStatefulWidget {
  static const routeName = '/create-post';
  const CreatePostScreen({super.key});

  @override
  ConsumerState<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends ConsumerState<CreatePostScreen> {
  late final TextEditingController _postController;
  File? file; // image or video file
  String fileType = 'image';
  bool isLoading = false;
  @override
  void initState() {
    _postController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    _postController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          TextButton(
            onPressed: makePost,
            child: Text('Post'),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: Constants.defaultPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ProfileInfo(),
              // post text field
              TextField(
                controller: _postController,
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  hintText: 'What\'s on ypur mind',
                  hintStyle: TextStyle(
                    fontSize: 18,
                    color: AppColors.darkGreyColor,
                  ),
                ),
                keyboardType: TextInputType.multiline,
                minLines: 1,
                maxLines: 18,
              ),
              const SizedBox(height: 20),
              file != null
                  ? Imagevideoview(
                      filetype: fileType,
                      file: file!,
                    )
                  : PickFileWidget(
                      pickImage: () async {
                        fileType = 'image';
                        file = await pickImage();
                        setState(() {});
                      },
                      pickVideo: () async {
                        fileType = 'video';
                        file = await pickvideo();
                        setState(() {});
                      },
                    ),
              const SizedBox(height: 20),
              isLoading
                  ? const Center(
                      child: CircularProgressIndicator(),
                    )
                  : Roundbutton(
                      onPressed: makePost,
                      label: 'Post',
                    ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> makePost() async {
    setState(() => isLoading = true);
    await ref
        .read(postsProvider)
        .makePost(
          content: _postController.text,
          file: file!,
          postType: fileType,
        )
        .then((value) {
      setState(() {
        isLoading = false;
      });
      Navigator.of(context).pop();
    }).catchError((error) {
      setState(() {
        isLoading = false;
      });
    });
    setState(() {
      isLoading = false;
    });
  }
}

class PickFileWidget extends StatelessWidget {
  final VoidCallback pickImage;
  final VoidCallback pickVideo;

  const PickFileWidget({
    Key? key,
    required this.pickImage,
    required this.pickVideo,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextButton(
          onPressed: pickImage,
          child: Text("Pick Image"),
        ),
        const Divider(),
        TextButton(
          onPressed: pickVideo,
          child: Text("Pick video"),
        )
      ],
    );
  }
}

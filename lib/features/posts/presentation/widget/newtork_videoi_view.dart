// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class NetworkvideoView extends StatefulWidget {
  final String videoUrl;
  const NetworkvideoView({
    Key? key,
    required this.videoUrl,
  }) : super(key: key);

  @override
  State<NetworkvideoView> createState() => _NetworkvideoViewState();
}

class _NetworkvideoViewState extends State<NetworkvideoView> {
  late final VideoPlayerController _videoController;
  bool isplaying = false;
  @override
  void initState() {
    _videoController = VideoPlayerController.networkUrl(
      Uri.parse(widget.videoUrl),
    )..initialize().then((value) {
        setState(() {});
      });
    super.initState();
  }

  @override
  void dispose() {
    _videoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: _videoController.value.aspectRatio,
      child: Stack(
        children: [
          VideoPlayer(_videoController),
          Positioned(
            top: 0,
            bottom: 0,
            left: 0,
            right: 0,
            child: IconButton(
              onPressed: () {
                if (isplaying) {
                  _videoController.pause();
                } else {
                  _videoController.play();
                }
                isplaying = !isplaying;
                setState(() {});
              },
              icon: Icon(
                isplaying ? Icons.pause_circle : Icons.play_circle,
              ),
            ),
          )
        ],
      ),
    );
  }
}

import 'package:facebook_app/core/constants/app_colors.dart';
import 'package:facebook_app/core/screens/loading_screen.dart';
import 'package:facebook_app/core/utils/utils.dart';
import 'package:facebook_app/features/chat/presentation/widgets/chat_user_info.dart';
import 'package:facebook_app/features/chat/presentation/widgets/message_list.dart';
import 'package:facebook_app/features/chat/providers/chat_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ChatScreen extends ConsumerStatefulWidget {
  static const routeName = '/chat-screen';
  final String userId;
  const ChatScreen({
    super.key,
    required this.userId,
  });

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen> {
  late final String chatroomId;
  late final TextEditingController messageController;
  @override
  void initState() {
    messageController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    messageController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: ref.watch(chatProvider).createChatroom(userId: widget.userId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Loader();
        }
        chatroomId = snapshot.data ?? "No chatroom id";
        return Scaffold(
          backgroundColor: AppColors.realWhiteColor,
          appBar: AppBar(
            leading: IconButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              icon: const Icon(
                Icons.arrow_back_ios,
                color: AppColors.messengerBlue,
              ),
            ),
            titleSpacing: 0,
            title: ChatUserInfo(userId: widget.userId),
          ),
          body: Column(
            children: [
              Expanded(
                child: MessageList(
                  chatroomId: chatroomId,
                ),
              ),
              const Divider(),
              _buildMessageInput(),
            ],
          ),
        );
      },
    );
  }

  //chat text field
  Widget _buildMessageInput() {
    return Container(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          IconButton(
            onPressed: () async {
              final image = await pickImage();
              if (image == null) return;
              await ref.read(chatProvider).sendFileMessage(
                    file: image,
                    chatroomId: chatroomId,
                    receiverId: widget.userId,
                    messageType: 'image',
                  );
            },
            icon: const Icon(Icons.image),
          ),
          IconButton(
            onPressed: () async {
              final video = await pickvideo();
              if (video == null) return;
              await ref.read(chatProvider).sendFileMessage(
                    file: video,
                    chatroomId: chatroomId,
                    receiverId: widget.userId,
                    messageType: 'video',
                  );
            },
            icon: const Icon(Icons.image),
          ),
          //TextField
          Expanded(
            child: Container(
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.messengerGrey,
                borderRadius: BorderRadius.circular(15),
              ),
              child: TextField(
                controller: messageController,
                decoration: const InputDecoration(
                  hintText: 'Aa',
                  hintStyle: TextStyle(),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.only(
                    left: 20,
                    bottom: 10,
                  ),
                ),
                textInputAction: TextInputAction.done,
              ),
            ),
          ),
          IconButton(
              onPressed: () async {
                //add functionalitty to handle send button press
                await ref.read(chatProvider).sendMessage(
                      message: messageController.text,
                      chatroomId: chatroomId,
                      receiverId: widget.userId,
                    );
                messageController.clear();
              },
              icon: const Icon(
                Icons.send,
                color: AppColors.messengerBlue,
              ))
        ],
      ),
    );
  }
}

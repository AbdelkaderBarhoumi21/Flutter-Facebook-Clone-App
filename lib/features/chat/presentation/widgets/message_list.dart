import 'package:facebook_app/core/screens/error_screen.dart';
import 'package:facebook_app/core/screens/loading_screen.dart';
import 'package:facebook_app/features/chat/presentation/widgets/receive_message.dart';
import 'package:facebook_app/features/chat/presentation/widgets/sent_message.dart';
import 'package:facebook_app/features/chat/providers/chat_provider.dart';
import 'package:facebook_app/features/chat/repository/get_all_messages_providers.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MessageList extends ConsumerWidget {
  final String chatroomId;

  const MessageList({
    super.key,
    required this.chatroomId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final messageList = ref.watch(getAllMessagesProviders(chatroomId));
    final myUid = FirebaseAuth.instance.currentUser!.uid;
    return messageList.when(
      data: (messages) {
        return ListView.builder(
          reverse: true,
          itemCount: messages.length,
          itemBuilder: (context, index) {
            final message = messages.elementAt(index);
            final isMyMessage = message.senderId == myUid;
            if (!isMyMessage) {
              ref.read(chatProvider).seenMessage(
                    chatroomId: chatroomId,
                    messageId: message.messageId,
                  );
            }
            if (isMyMessage) {
              return SentMessage(message: message);
            } else {
              return ReceiveMessage(message: message);
            }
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

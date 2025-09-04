import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:facebook_app/core/constants/firebase_collection_names.dart';
import 'package:facebook_app/core/constants/firebase_field_name.dart';
import 'package:facebook_app/features/chat/models/message.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final getAllMessagesProviders = StreamProvider.autoDispose
    .family<Iterable<Message>, String>((ref, String chatroomId) {
  final myUid = FirebaseAuth.instance.currentUser!.uid;
  final controller = StreamController<Iterable<Message>>();
  final sub = FirebaseFirestore.instance
      .collection(FirebaseCollectionNames.chatrooms)
      .doc(chatroomId)
      .collection(FirebaseCollectionNames.messages)
      .orderBy(FirebaseFieldNames.timestamp, descending: true)
      .snapshots()
      .listen((snapshot) {
    final messages = snapshot.docs.map(
      (messagesData) => Message.fromMap(
        messagesData.data(),
      ),
    );
    controller.sink.add(messages);
  });
  ref.onDispose(() {
    controller.close();
    sub.cancel();
  });
  return controller.stream;
});

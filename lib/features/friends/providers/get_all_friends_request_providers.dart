import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:facebook_app/core/constants/firebase_collection_names.dart';
import 'package:facebook_app/core/constants/firebase_field_name.dart';
import 'package:facebook_app/features/auth/models/user.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final getAllFriendsRequestProvider = StreamProvider.autoDispose((ref) {
  final myUid = FirebaseAuth.instance.currentUser!.uid;
  final controller = StreamController<Iterable<String>>();
  final sub = FirebaseFirestore.instance
      .collection(FirebaseCollectionNames.users)
      .where(FirebaseFieldNames.uid, isEqualTo: myUid)
      .limit(1)
      .snapshots()
      .listen((snapshot) {
    final userDate = snapshot.docs.first;
    final user = UserModel.fromMap(userDate.data());
    controller.sink.add(user.receivedRequests);
  });
  ref.onDispose(() {
    sub.cancel();
    controller.close();
  });
  return controller.stream;
});

import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:facebook_app/core/constants/firebase_collection_names.dart';
import 'package:facebook_app/core/constants/firebase_field_name.dart';
import 'package:facebook_app/features/posts/models/post.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final getAllPostsProviders = StreamProvider.autoDispose<Iterable<Post>>((ref) {
  final controller = StreamController<Iterable<Post>>();
  final sub = FirebaseFirestore.instance
      .collection(FirebaseCollectionNames.posts)
      .orderBy(FirebaseFieldNames.datePublished, descending: true)
      .snapshots()
      .listen((snapshot) {
    final posts = snapshot.docs.map(
      (postDate) => Post.fromMap(
        postDate.data(),
      ),
    );
    controller.sink.add(posts);
  });
  ref.onDispose(() {
    sub.cancel();
    controller.close();
  });
  return controller.stream;
});

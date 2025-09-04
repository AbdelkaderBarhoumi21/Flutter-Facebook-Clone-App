import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:facebook_app/core/constants/firebase_collection_names.dart';
import 'package:facebook_app/core/constants/firebase_field_name.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

@immutable
class FriendRepository {
  final _myuid = FirebaseAuth.instance.currentUser!.uid;
  final _fireStore = FirebaseFirestore.instance;
  // send friend request
  Future<String?> sendFriendRequest({
    required String userId,
  }) async {
    try {
      //add my uid to other person
      _fireStore.collection(FirebaseCollectionNames.users).doc(userId).update(
        {
          FirebaseFieldNames.receivedRequests: FieldValue.arrayUnion(
            [_myuid],
          ),
        },
      );
      // add other person uid inside my own sent request
      _fireStore.collection(FirebaseCollectionNames.users).doc(_myuid).update(
        {
          FirebaseFieldNames.sentRequests: FieldValue.arrayUnion(
            [userId],
          ),
        },
      );
      return null;
    } catch (e) {
      return e.toString();
    }
  }

  //accept friend request
  Future<String?> acceptFriendRequest({
    required String userId,
  }) async {
    try {
      // add your uid inside other person's list
      await _fireStore
          .collection(FirebaseCollectionNames.users)
          .doc(userId)
          .update(
        {
          FirebaseFieldNames.friends: FieldValue.arrayUnion([_myuid]),
        },
      );
      //add other person's id inside your own friends list
      await _fireStore
          .collection(FirebaseCollectionNames.users)
          .doc(_myuid)
          .update(
        {
          FirebaseFieldNames.friends: FieldValue.arrayUnion([userId]),
        },
      );
      //remober sent and recieved friend request
      removeFriendRequest(userId: userId);

      return null;
    } catch (e) {
      return e.toString();
    }
  }

  Future<String?> removeFriendRequest({
    required String userId,
  }) async {
    try {
      // add your uid inside other person's list
      await _fireStore
          .collection(FirebaseCollectionNames.users)
          .doc(userId)
          .update(
        {
          FirebaseFieldNames.receivedRequests: FieldValue.arrayRemove([_myuid]),
          FirebaseFieldNames.sentRequests: FieldValue.arrayRemove([_myuid])
        },
      );
      //add other person's id inside your own friends list
      await _fireStore
          .collection(FirebaseCollectionNames.users)
          .doc(_myuid)
          .update(
        {
          FirebaseFieldNames.sentRequests: FieldValue.arrayRemove([userId]),
          FirebaseFieldNames.receivedRequests: FieldValue.arrayRemove([userId])
        },
      );
      return null;
    } catch (e) {
      return e.toString();
    }
  }

  Future<String?> removeFriend({
    required String userId,
  }) async {
    try {
      // add your uid inside other person's list
      await _fireStore
          .collection(FirebaseCollectionNames.users)
          .doc(userId)
          .update(
        {
          FirebaseFieldNames.friends: FieldValue.arrayRemove([_myuid]),
        },
      );
      //add other person's id inside your own friends list
      await _fireStore
          .collection(FirebaseCollectionNames.users)
          .doc(_myuid)
          .update(
        {
          FirebaseFieldNames.friends: FieldValue.arrayRemove([userId]),
        },
      );
      return null;
    } catch (e) {
      return e.toString();
    }
  }
}

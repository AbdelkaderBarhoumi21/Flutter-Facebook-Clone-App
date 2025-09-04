import 'package:facebook_app/core/constants/app_colors.dart';
import 'package:facebook_app/core/constants/constants.dart';
import 'package:facebook_app/core/constants/extensions.dart';
import 'package:facebook_app/core/screens/error_screen.dart';
import 'package:facebook_app/core/screens/loading_screen.dart';
import 'package:facebook_app/core/widgets/round_button.dart';
import 'package:facebook_app/features/auth/providers/get_user_info_by_id_as_stream_provider.dart';
import 'package:facebook_app/features/chat/presentation/screens/chat_screen.dart';
import 'package:facebook_app/features/friends/presentation/widgets/add_friend_button.dart';

import 'package:facebook_app/features/posts/presentation/widget/icon_text_button.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProfileScreen extends ConsumerWidget {
  final String? userId;
  const ProfileScreen({
    super.key,
    this.userId,
  });
  static const routeName = '/profile';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final myUid = FirebaseAuth.instance.currentUser!.uid;
    final uid = userId ?? myUid;
    final userInfo = ref.watch(getUserInfoByIdAsStreamProvider(uid));
    return userInfo.when(
      data: (userDate) {
        return SafeArea(
          child: Scaffold(
            appBar: userId != myUid
                ? AppBar(
                    title: const Text('Profile Screen'),
                  )
                : null,
            backgroundColor: AppColors.whiteColor,
            body: Padding(
              padding: Constants.defaultPadding,
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: NetworkImage(userDate.profilePicUrl),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    userDate.fullName,
                    style: const TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 21,
                    ),
                  ),
                  const SizedBox(height: 20),
                  userId == myUid
                      ? _buildAddTostoryButton()
                      : AddFriendButton(
                          user: userDate,
                        ),
                  const SizedBox(height: 10),
                  Roundbutton(
                    onPressed: () {
                      Navigator.of(context).pushNamed(
                        ChatScreen.routeName,
                        arguments: {'userId': userId},
                      );
                    },
                    label: 'Send Message',
                    color: Colors.transparent,
                  ),
                  const SizedBox(height: 10),
                  _buildProfileInfo(
                    email: userDate.email,
                    gender: userDate.gender,
                    birthday: userDate.birthDay,
                  )
                ],
              ),
            ),
          ),
        );
      },
      error: (error, stacktrace) {
        return ErrorScreen(error: error.toString());
      },
      loading: () {
        return const Loader();
      },
    );
  }

  _buildAddTostoryButton() =>
      Roundbutton(onPressed: () {}, label: 'Add to story');
  _buildProfileInfo({
    required String email,
    required String gender,
    required DateTime birthday,
  }) =>
      Column(
        children: [
          IconTextbutton(
              icon: gender == 'male' ? Icons.male : Icons.female,
              label: gender),
          const SizedBox(height: 10),
          IconTextbutton(icon: Icons.cake, label: birthday.yMMMEd()),
          const SizedBox(height: 10),
          IconTextbutton(icon: Icons.email, label: email),
        ],
      );
}

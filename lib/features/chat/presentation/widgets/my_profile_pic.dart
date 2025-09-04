import 'package:facebook_app/core/screens/error_screen.dart';
import 'package:facebook_app/core/screens/loading_screen.dart';
import 'package:facebook_app/features/auth/providers/get_user_info_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MyProfilepic extends ConsumerWidget {
  const MyProfilepic({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userInfo = ref.watch(getUserInfoProvider);
    return userInfo.when(
      data: (user) {
        return CircleAvatar(
          radius: 30,
          backgroundImage: NetworkImage(user.profilePicUrl),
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
}

import 'package:facebook_app/core/constants/constants.dart';
import 'package:facebook_app/core/screens/home_screen.dart';
import 'package:facebook_app/core/utils/utils.dart';
import 'package:facebook_app/core/widgets/round_button.dart';
import 'package:facebook_app/features/auth/providers/auth_providers.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class VerifyEmailScreen extends ConsumerWidget {
  const VerifyEmailScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Padding(
        padding: Constants.defaultPadding,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Roundbutton(
              onPressed: () async {
                await ref.read(authProvider).verifyEmail().then((value) {
                  if (value == null) {
                    showToastMessage(
                        Text: 'Email verification sent to your email ');
                  }
                });
              },
              label: 'verify email',
            ),
            const SizedBox(height: 20),
            Roundbutton(
              onPressed: () async {
                await FirebaseAuth.instance.currentUser!.reload();
                final emailVerified =
                    FirebaseAuth.instance.currentUser?.emailVerified;
                if (emailVerified == true) {
                  Navigator.of(context).pushNamed(HomeScreen.routeName);
                }
              },
              label: 'Refresh',
            ),
            const SizedBox(height: 20),
            Roundbutton(
              onPressed: () async {
                ref.read(authProvider).signOut();
              },
              label: 'Change Email',
            ),
          ],
        ),
      ),
    );
  }
}

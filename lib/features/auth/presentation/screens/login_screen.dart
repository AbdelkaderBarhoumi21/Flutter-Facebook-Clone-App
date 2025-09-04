import 'package:facebook_app/core/constants/constants.dart';
import 'package:facebook_app/core/widgets/round_button.dart';
import 'package:facebook_app/core/widgets/round_text_field.dart';
import 'package:facebook_app/features/auth/presentation/screens/create_account_screen.dart';
import 'package:facebook_app/features/auth/providers/auth_providers.dart';
import 'package:facebook_app/features/auth/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final _formekey = GlobalKey<FormState>();

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  bool isLoading = false;
  @override
  void initState() {
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> login() async {
    if (_formekey.currentState!.validate()) {
      _formekey.currentState!.save();
      setState(() {
        isLoading = true;
      });
      await ref.read(authProvider).signIn(
            email: _emailController.text,
            password: _passwordController.text,
          );
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: Constants.defaultPadding,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          mainAxisSize: MainAxisSize.max,
          children: [
            Image.asset(
              "assets/icons/fb_logo.png",
              width: 60,
            ),
            Form(
              key: _formekey,
              child: Column(
                children: [
                  RoundTextField(
                    controller: _emailController,
                    hintText: 'Email',
                    textInputAction: TextInputAction.next,
                    keyboardType: TextInputType.emailAddress,
                    validator: validateEmail,
                  ),
                  const SizedBox(height: 15),
                  RoundTextField(
                    controller: _passwordController,
                    hintText: 'Password',
                    textInputAction: TextInputAction.done,
                    keyboardType: TextInputType.visiblePassword,
                    isPassword: true,
                    validator: validatePassword,
                  ),
                  const SizedBox(height: 15),
                  Roundbutton(
                    onPressed: login,
                    label: 'Login',
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    "Forget password ",
                    style: TextStyle(fontSize: 18),
                  )
                ],
              ),
            ),
            Column(
              children: [
                Roundbutton(
                  onPressed: () {
                    Navigator.of(context)
                        .pushNamed(CreateAccountScreen.routeName);
                  },
                  label: 'Create new account',
                  color: Colors.transparent,
                ),
                const SizedBox(height: 15),
                Image.asset(
                  'assets/icons/meta.png',
                  height: 50,
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}

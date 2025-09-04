import 'package:facebook_app/core/constants/app_colors.dart';
import 'package:facebook_app/core/constants/constants.dart';
import 'package:facebook_app/core/widgets/round_icon_button.dart';
import 'package:facebook_app/features/chat/presentation/widgets/chat_list.dart';
import 'package:facebook_app/features/chat/presentation/widgets/my_profile_pic.dart';
import 'package:facebook_app/features/story/presentations/screens/create_story_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

//list of chats
class ChatsScreen extends ConsumerStatefulWidget {
  static const routeName = '/chats-screen';
  const ChatsScreen({super.key});

  @override
  ConsumerState<ChatsScreen> createState() => _ChatsScreenState();
}

class _ChatsScreenState extends ConsumerState<ChatsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Padding(
          padding: Constants.defaultPadding,
          child: SingleChildScrollView(
            child: Column(
              children: [
                // build chats app bar
                _buildChatAppBar(),
                const SizedBox(height: 20),
                //search
                _buildChatsSearchWidget(),
                const SizedBox(height: 20),
                //chats list
                const SizedBox(
                  height: 600,
                  child: ChatsList(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildChatAppBar() => Row(
        children: [
          const MyProfilepic(),
          const SizedBox(width: 5),
          const Text(
            "Chats",
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Spacer(),
          RoundIconButton(
            icon: FontAwesomeIcons.camera,
            onPressed: () {
              Navigator.of(context).pushNamed(CreateStoryScreen.routeNAme);
            },
          )
        ],
      );
  Widget _buildChatsSearchWidget(
          // required TextEditingController controller,
          ) =>
      Container(
        decoration: BoxDecoration(
            color: AppColors.greyColor.withOpacity(0.5),
            borderRadius: BorderRadius.circular(15)),
        child: const Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(width: 15),
            const Icon(Icons.search),
            const SizedBox(width: 15),
            Expanded(
              child: TextField(
                // controller: controller,
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  hintText: 'Search',
                  hintStyle: TextStyle(),
                ),
              ),
            )
          ],
        ),
      );
}

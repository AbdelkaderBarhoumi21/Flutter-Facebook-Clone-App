import 'package:facebook_app/core/constants/app_colors.dart';
import 'package:facebook_app/core/constants/constants.dart';
import 'package:facebook_app/core/widgets/round_icon_button.dart';
import 'package:facebook_app/features/chat/presentation/screens/chats_screen.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HomeScreen extends StatefulWidget {
  static const routeName = '/home';
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late final TabController _tabController;
  @override
  void initState() {
    _tabController = TabController(length: 5, vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        backgroundColor: AppColors.greyColor,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: AppColors.whiteColor,
          title: _buildFacebookText(),
          actions: [
            _buildSearchWdiget(),
            _buildMessengerWdiget(),
          ],
          bottom: TabBar(
            controller: _tabController,
            tabs: Constants.getHomeScreenTab(_tabController.index),
            onTap: (index) {
              setState(() {});
            },
          ),
        ),
        body: TabBarView(
          controller: _tabController,
          children: Constants.screens,
        ),
      ),
    );
  }

  Widget _buildFacebookText() => const Text(
        "facebook",
        style: TextStyle(
          color: AppColors.blueColor,
          fontSize: 30,
          fontWeight: FontWeight.bold,
        ),
      );

  Widget _buildSearchWdiget() =>
      const RoundIconButton(icon: FontAwesomeIcons.magnifyingGlass);

  Widget _buildMessengerWdiget() => InkWell(
        onTap: () {
          Navigator.of(context).pushNamed(ChatsScreen.routeName);
        },
        child: const RoundIconButton(icon: FontAwesomeIcons.facebookMessenger),
      );
}

import 'package:facebook_app/core/screens/error_screen.dart';
import 'package:facebook_app/core/screens/home_screen.dart';
import 'package:facebook_app/core/screens/profile_screen.dart';
import 'package:facebook_app/features/chat/presentation/screens/chat_screen.dart';
import 'package:facebook_app/features/chat/presentation/screens/chats_screen.dart';
import 'package:facebook_app/features/posts/presentation/screens/comment_screen.dart';
import 'package:facebook_app/features/posts/presentation/screens/create_post_screen.dart';
import 'package:facebook_app/features/auth/presentation/screens/create_account_screen.dart';
import 'package:facebook_app/features/story/models/story.dart';
import 'package:facebook_app/features/story/presentations/screens/create_story_screen.dart';
import 'package:facebook_app/features/story/presentations/screens/story_view_screen.dart';
import 'package:flutter/cupertino.dart';

class Routes {
  static Route OnGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case CreateAccountScreen.routeName:
        return _cupertinoRoute(
          const CreateAccountScreen(),
        );
      case HomeScreen.routeName:
        return _cupertinoRoute(
          const HomeScreen(),
        );
      case CreatePostScreen.routeName:
        return _cupertinoRoute(
          const CreatePostScreen(),
        );
      case CommentScreen.routeName:
        final postId = settings.arguments as String;
        return _cupertinoRoute(
          CommentScreen(postId: postId),
        );
      case ProfileScreen.routeName:
        final userId = settings.arguments as String;
        return _cupertinoRoute(
          ProfileScreen(
            userId: userId,
          ),
        );
      case CreateStoryScreen.routeNAme:
        return _cupertinoRoute(
          const CreateStoryScreen(),
        );
      case StoryViewScreen.routeName:
        final stories = settings.arguments as List<Story>;
        return _cupertinoRoute(
          StoryViewScreen(
            stories: stories,
          ),
        );
      case ChatScreen.routeName:
        final arguments = settings.arguments as Map<String, dynamic>;
        final userId = arguments['userId'] as String;
        return _cupertinoRoute(
          ChatScreen(
            userId: userId,
          ),
        );
      case ChatsScreen.routeName:
        return _cupertinoRoute(
          const ChatsScreen(),
        );

      default:
        return _cupertinoRoute(
            ErrorScreen(error: 'Wrong Route provided ${settings.name}'));
    }
  }

  static Route _cupertinoRoute(Widget view) => CupertinoPageRoute(
        builder: (builder) => view,
      );
  Routes._();
}

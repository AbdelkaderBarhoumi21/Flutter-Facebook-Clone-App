import 'package:facebook_app/core/screens/error_screen.dart';
import 'package:facebook_app/core/screens/loading_screen.dart';
import 'package:facebook_app/features/friends/presentation/widgets/request_tile.dart';
import 'package:facebook_app/features/friends/providers/get_all_friends_request_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RequestsList extends ConsumerStatefulWidget {
  const RequestsList({super.key});

  @override
  ConsumerState<RequestsList> createState() => _RequestsListState();
}

class _RequestsListState extends ConsumerState<RequestsList> {
  @override
  Widget build(BuildContext context) {
    final requestList = ref.watch(getAllFriendsRequestProvider);
    return requestList.when(
      data: (requests) {
        return SliverList.builder(
          itemCount: requests.length,
          itemBuilder: (context, index) {
            final userId = requests.elementAt(index);
            return RequestTile(userId: userId);
          },
        );
      },
      error: (error, StackTrace) {
        return SliverToBoxAdapter(
          child: ErrorScreen(error: error.toString()),
        );
      },
      loading: () {
        return const SliverToBoxAdapter(
          child: Loader(),
        );
      },
    );
  }
}

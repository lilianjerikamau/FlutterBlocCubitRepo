import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'posts_bloc.dart';
import 'posts_event.dart';
import 'posts_state.dart';

class PostsPage extends StatelessWidget {

  const PostsPage({super.key});

  @override
  Widget build(BuildContext context) {

    return BlocBuilder<PostsBloc, PostsState>(
      builder: (context, state) {

        if (state is PostsLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is PostsSuccess) {
          return ListView(
            children: state.posts
                .map((e) => ListTile(title: Text(e)))
                .toList(),
          );
        }

        if (state is PostsError) {
          return Center(child: Text(state.message));
        }

        return Center(
          child: ElevatedButton(
            onPressed: () {
              context.read<PostsBloc>().add(FetchPosts());
            },
            child: const Text("Load Posts"),
          ),
        );
      },
    );
  }
}
// User taps button
// ↓
// FetchPostsEvent sent
// ↓
// BLoC processes event
// ↓
// Emits Loading state
// ↓
// Calls API
// ↓
// Emits Success state
// ↓
// UI rebuilds
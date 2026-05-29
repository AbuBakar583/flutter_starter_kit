import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/app_failure.dart';
import '../../domain/entities/posts_snapshot.dart';
import '../providers/posts_providers.dart';

class PostsScreen extends ConsumerWidget {
  const PostsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final posts = ref.watch(postsProvider);

    return SafeArea(
      child: posts.when(
        data: (snapshot) {
          if (snapshot.posts.isEmpty) {
            return const Center(child: Text('No posts available.'));
          }

          return RefreshIndicator(
            onRefresh: () async {
              ref.invalidate(postsProvider);
              await ref.read(postsProvider.future);
            },
            child: ListView.builder(
              padding: const EdgeInsets.all(24),
              itemCount: snapshot.posts.length + 1,
              itemBuilder: (_, index) {
                if (index == 0) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: _PostsStatusBanner(snapshot: snapshot),
                  );
                }

                final post = snapshot.posts[index - 1];

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16),
                    leading: CircleAvatar(child: Text('${post.id}')),
                    title: Text(post.title),
                    subtitle: Text(
                      'Domain entity rendered from the posts feature.',
                    ),
                  ),
                );
              },
            ),
          );
        },
        loading: () {
          return const Center(child: CircularProgressIndicator());
        },
        error: (error, _) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                error is AppFailure ? error.message : 'Something went wrong.',
                textAlign: TextAlign.center,
              ),
            ),
          );
        },
      ),
    );
  }
}

class _PostsStatusBanner extends StatelessWidget {
  const _PostsStatusBanner({required this.snapshot});

  final PostsSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    final label = snapshot.isFromCache ? 'Cached data' : 'Live data';
    final detail = snapshot.warning?.message;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: ListTile(
          dense: true,
          leading: Icon(
            snapshot.isFromCache ? Icons.cloud_off : Icons.cloud_done,
          ),
          title: Text(label),
          subtitle: detail == null ? null : Text(detail),
        ),
      ),
    );
  }
}

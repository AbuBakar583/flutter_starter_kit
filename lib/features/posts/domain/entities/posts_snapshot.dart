import '../../../../core/errors/app_failure.dart';
import 'post.dart';

enum PostsSource { remote, cache }

class PostsSnapshot {
  const PostsSnapshot({
    required this.posts,
    required this.source,
    this.warning,
  });

  final List<Post> posts;
  final PostsSource source;
  final AppFailure? warning;

  bool get isFromCache => source == PostsSource.cache;
}

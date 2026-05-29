import '../../../../core/errors/result.dart';
import '../entities/posts_snapshot.dart';

abstract interface class PostsRepository {
  Future<Result<PostsSnapshot>> getPosts();
}

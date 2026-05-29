import '../../../../core/errors/result.dart';
import '../entities/posts_snapshot.dart';
import '../repositories/posts_repository.dart';

class GetPostsUseCase {
  GetPostsUseCase(this._repository);

  final PostsRepository _repository;

  Future<Result<PostsSnapshot>> call() {
    return _repository.getPosts();
  }
}

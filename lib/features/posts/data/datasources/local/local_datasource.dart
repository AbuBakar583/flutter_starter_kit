import 'package:drift/drift.dart';

import '../../models/post_model.dart';
import 'posts_database.dart';

class PostsLocalDataSource {
  PostsLocalDataSource(this.db);

  final PostsDatabase db;

  Future<List<PostModel>> getPosts() async {
    final result = await db.fetchPosts();

    return result.map((e) => PostModel(id: e.id, title: e.title)).toList();
  }

  Future<void> savePosts(List<PostModel> posts) async {
    final companions = posts
        .map(
          (e) =>
              CachedPostsTableCompanion.insert(id: Value(e.id), title: e.title),
        )
        .toList();

    await db.replacePosts(companions);
  }
}

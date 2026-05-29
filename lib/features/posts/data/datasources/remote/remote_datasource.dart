import 'package:dio/dio.dart';

import '../../models/post_model.dart';

class PostsRemoteDataSource {
  PostsRemoteDataSource(this.dio);

  final Dio dio;

  Future<List<PostModel>> fetchPosts() async {
    final response = await dio.get('/posts');
    final data = response.data;

    if (data is! List) {
      throw const FormatException('Expected a list of posts from the server.');
    }

    return data
        .map(
          (item) => PostModel.fromJson(Map<String, dynamic>.from(item as Map)),
        )
        .toList();
  }
}

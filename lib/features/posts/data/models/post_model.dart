import '../../domain/entities/post.dart';

class PostModel {
  const PostModel({required this.id, required this.title});

  final int id;
  final String title;

  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(id: json['id'] as int, title: json['title'] as String);
  }

  factory PostModel.fromEntity(Post post) {
    return PostModel(id: post.id, title: post.title);
  }

  Post toEntity() {
    return Post(id: id, title: title);
  }
}

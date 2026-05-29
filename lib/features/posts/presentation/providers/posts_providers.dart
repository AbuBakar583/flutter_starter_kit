import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/app_providers.dart';
import '../../data/datasources/local/local_datasource.dart';
import '../../data/datasources/local/posts_database.dart';
import '../../data/datasources/remote/remote_datasource.dart';
import '../../data/repositories/posts_repository_impl.dart';
import '../../domain/entities/posts_snapshot.dart';
import '../../domain/repositories/posts_repository.dart';
import '../../domain/usecases/get_posts_usecase.dart';

final postsDatabaseProvider = Provider<PostsDatabase>((ref) {
  final database = PostsDatabase();
  ref.onDispose(database.close);
  return database;
});

final postsRemoteDataSourceProvider = Provider<PostsRemoteDataSource>((ref) {
  return PostsRemoteDataSource(ref.read(dioProvider));
});

final postsLocalDataSourceProvider = Provider<PostsLocalDataSource>((ref) {
  return PostsLocalDataSource(ref.read(postsDatabaseProvider));
});

final postsRepositoryProvider = Provider<PostsRepository>((ref) {
  return PostsRepositoryImpl(
    remoteDataSource: ref.read(postsRemoteDataSourceProvider),
    localDataSource: ref.read(postsLocalDataSourceProvider),
    networkInfo: ref.read(networkInfoProvider),
  );
});

final getPostsUseCaseProvider = Provider<GetPostsUseCase>((ref) {
  return GetPostsUseCase(ref.read(postsRepositoryProvider));
});

final postsProvider = FutureProvider<PostsSnapshot>((ref) async {
  final result = await ref.read(getPostsUseCaseProvider).call();

  return result.when(
    success: (snapshot) => snapshot,
    failure: (failure) => throw failure,
  );
});

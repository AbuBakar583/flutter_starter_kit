import 'package:dio/dio.dart';

import '../../../../core/errors/app_failure.dart';
import '../../../../core/errors/result.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/post.dart';
import '../../domain/entities/posts_snapshot.dart';
import '../../domain/repositories/posts_repository.dart';
import '../datasources/local/local_datasource.dart';
import '../datasources/remote/remote_datasource.dart';
import '../models/post_model.dart';

class PostsRepositoryImpl implements PostsRepository {
  PostsRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  final PostsRemoteDataSource remoteDataSource;
  final PostsLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  @override
  Future<Result<PostsSnapshot>> getPosts() async {
    final cachedPostsResult = await _readCachedPosts();
    final hasConnection = await networkInfo.isConnected;

    if (!hasConnection) {
      return _resolveOfflineResult(cachedPostsResult);
    }

    try {
      final freshPosts = await remoteDataSource.fetchPosts();
      final posts = freshPosts
          .map((post) => post.toEntity())
          .toList(growable: false);
      final cacheWarning = await _savePostsToCache(freshPosts);

      return Success(
        PostsSnapshot(
          posts: posts,
          source: PostsSource.remote,
          warning: cacheWarning,
        ),
      );
    } on DioException catch (error) {
      final failure = ServerFailure(_messageFromDio(error), error);
      return _resolveFallbackResult(cachedPostsResult, failure);
    } on FormatException catch (error) {
      final failure = ServerFailure(error.message, error);
      return _resolveFallbackResult(cachedPostsResult, failure);
    } catch (error) {
      final failure = UnknownFailure(
        'Unexpected error while loading posts.',
        error,
      );
      return _resolveFallbackResult(cachedPostsResult, failure);
    }
  }

  Future<Result<List<Post>>> _readCachedPosts() async {
    try {
      final posts = await localDataSource.getPosts();
      return Success(
        posts.map((post) => post.toEntity()).toList(growable: false),
      );
    } catch (error) {
      return Failure(CacheFailure('Unable to read cached posts.', error));
    }
  }

  Future<AppFailure?> _savePostsToCache(List<PostModel> posts) async {
    try {
      await localDataSource.savePosts(posts);
      return null;
    } catch (error) {
      return CacheFailure(
        'Posts loaded, but cache could not be updated.',
        error,
      );
    }
  }

  Result<PostsSnapshot> _resolveOfflineResult(
    Result<List<Post>> cachedPostsResult,
  ) {
    const offlineFailure = NetworkUnavailableFailure(
      'No internet connection. Showing cached posts when available.',
    );

    return cachedPostsResult.when(
      success: (posts) {
        if (posts.isEmpty) {
          return const Failure<PostsSnapshot>(
            NetworkUnavailableFailure(
              'No internet connection and no cached posts are available.',
            ),
          );
        }

        return Success(
          PostsSnapshot(
            posts: posts,
            source: PostsSource.cache,
            warning: offlineFailure,
          ),
        );
      },
      failure: (failure) {
        return const Failure<PostsSnapshot>(
          NetworkUnavailableFailure(
            'No internet connection and cached posts could not be loaded.',
          ),
        );
      },
    );
  }

  Result<PostsSnapshot> _resolveFallbackResult(
    Result<List<Post>> cachedPostsResult,
    AppFailure remoteFailure,
  ) {
    return cachedPostsResult.when(
      success: (posts) {
        if (posts.isEmpty) {
          return Failure<PostsSnapshot>(remoteFailure);
        }

        return Success(
          PostsSnapshot(
            posts: posts,
            source: PostsSource.cache,
            warning: remoteFailure,
          ),
        );
      },
      failure: (cacheFailure) {
        return Failure<PostsSnapshot>(
          UnknownFailure(
            '${remoteFailure.message} Cache fallback also failed.',
            cacheFailure,
          ),
        );
      },
    );
  }

  String _messageFromDio(DioException error) {
    final statusCode = error.response?.statusCode;

    if (statusCode == null) {
      return 'Unable to reach the server.';
    }

    return 'Server request failed with status code $statusCode.';
  }
}

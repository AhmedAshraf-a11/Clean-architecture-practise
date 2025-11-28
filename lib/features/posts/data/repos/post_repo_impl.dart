import 'package:clean_arch_posts_app/core/errors/exceptions.dart';
import 'package:clean_arch_posts_app/core/errors/failures.dart';
import 'package:clean_arch_posts_app/core/network/network_info.dart';
import 'package:clean_arch_posts_app/features/posts/data/datasources/post_local_datasource.dart';
import 'package:clean_arch_posts_app/features/posts/data/datasources/post_remote_datasource.dart';
import 'package:clean_arch_posts_app/features/posts/data/models/post_model.dart';
import 'package:clean_arch_posts_app/features/posts/domain/entities/posts.dart';
import 'package:clean_arch_posts_app/features/posts/domain/repos/posts_repo.dart';
import 'package:dartz/dartz.dart';

typedef DeleteOrUpdateOrAddPost = Future<Unit> Function();

class PostRepoImpl implements PostsRepo {
  final PostRemoteDatasource remoteDatasource;
  final PostLocalDatasource localDatasource;
  final NetworkInfo networkInfo;

  PostRepoImpl({
    required this.networkInfo,
    required this.remoteDatasource,
    required this.localDatasource,
  });
  @override
  Future<Either<Failure, List<Post>>> getAllPosts() async {
    if (await networkInfo.isConnected) {
      try {
        final remotPosts = await remoteDatasource.getAllPosts();
        localDatasource.cachePosts(remotPosts);
        return Right(remotPosts);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      try {
        final localPosts = await localDatasource.getCachedPosts();
        return Right(localPosts);
      } on EmptyCacheException {
        return Left(EmptyCacheFailure());
      }
    }
  }

  @override
  Future<Either<Failure, Unit>> addPost(Post post) async {
    final PostModel postModel = PostModel(title: post.title, body: post.body);
    return await _getResult(() {
      return remoteDatasource.addPost(postModel);
    });
  }

  @override
  Future<Either<Failure, Unit>> deletePost(int postID) async {
    return await _getResult(() {
      return remoteDatasource.deletePost(postID);
    });
  }

  @override
  Future<Either<Failure, Unit>> updatePost(Post post) async {
    final PostModel postModel = PostModel(
      title: post.title,
      body: post.body,
      id: post.id,
    );
    return await _getResult(() {
      return remoteDatasource.updatePost(postModel);
    });
  }

  Future<Either<Failure, Unit>> _getResult(
    DeleteOrUpdateOrAddPost deleteOrUpdateOrAddPost,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        await deleteOrUpdateOrAddPost();
        return Right(unit);
      } on ServerException {
        return Left(ServerFailure());
      }
    } else {
      return Left(OfflineFailure());
    }
  }
}

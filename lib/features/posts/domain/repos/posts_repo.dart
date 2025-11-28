import 'package:clean_arch_posts_app/core/errors/failures.dart';
import 'package:clean_arch_posts_app/features/posts/domain/entities/posts.dart';
import 'package:dartz/dartz.dart';

abstract class PostsRepo {
  Future<Either<Failure, List<Post>>> getAllPosts();
  Future<Either<Failure, Unit>> deletePost(int postID);
  Future<Either<Failure, Unit>> updatePost(Post post);
  Future<Either<Failure, Unit>> addPost(Post post);
}

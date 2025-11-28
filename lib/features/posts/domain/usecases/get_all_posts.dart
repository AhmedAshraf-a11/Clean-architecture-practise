import 'package:clean_arch_posts_app/core/errors/failures.dart';
import 'package:clean_arch_posts_app/features/posts/domain/entities/posts.dart';
import 'package:clean_arch_posts_app/features/posts/domain/repos/posts_repo.dart';
import 'package:dartz/dartz.dart';

class GetAllPostsUsecase {
  final PostsRepo repo;
  GetAllPostsUsecase(this.repo);
  Future<Either<Failure, List<Post>>> call() async {
    return await repo.getAllPosts();
  }
}

import 'package:clean_arch_posts_app/core/errors/failures.dart';
import 'package:clean_arch_posts_app/features/posts/domain/entities/posts.dart';
import 'package:clean_arch_posts_app/features/posts/domain/repos/posts_repo.dart';
import 'package:dartz/dartz.dart';

class UpdatePostUsecase {
  final PostsRepo repo;
  UpdatePostUsecase(this.repo);
  Future<Either<Failure, Unit>> call(Post post) async {
    return await repo.updatePost(post);
  }
}

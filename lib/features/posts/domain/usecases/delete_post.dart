import 'package:clean_arch_posts_app/core/errors/failures.dart';
import 'package:clean_arch_posts_app/features/posts/domain/repos/posts_repo.dart';
import 'package:dartz/dartz.dart';

class DeletePostUsecase {
  final PostsRepo repo;
  DeletePostUsecase(this.repo);
  Future<Either<Failure, Unit>> call(int postID) async {
    return await repo.deletePost(postID);
  }
}

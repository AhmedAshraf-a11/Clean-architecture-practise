import 'package:bloc/bloc.dart';
import 'package:clean_arch_posts_app/core/errors/failures.dart';
import 'package:clean_arch_posts_app/core/strings/failure.dart';
import 'package:clean_arch_posts_app/features/posts/domain/entities/posts.dart';
import 'package:clean_arch_posts_app/features/posts/domain/usecases/get_all_posts.dart';
import 'package:equatable/equatable.dart';

part 'posts_event.dart';
part 'posts_state.dart';

class PostsBloc extends Bloc<PostsEvent, PostsState> {
  final GetAllPostsUsecase getAllPostsUsecase;
  PostsBloc({required this.getAllPostsUsecase}) : super(PostsInitial()) {
    on<PostsEvent>((event, emit) async {
      if (event is GetAllPostsEvent || event is RefreshAllPostsEvent) {
        emit(LoadingPostsState());
        final failureOrPosts = await getAllPostsUsecase.call();
        failureOrPosts.fold(
          (failure) {
            emit(ErrorPostsState(message: _mapFailureToMessage(failure)));
          },
          (posts) {
            emit(LoadedPostsState(posts: posts));
          },
        );
      }
    });
  }
  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case ServerFailure():
        return SERVER_FAILURE_MESSAGE;
      case EmptyCacheFailure():
        return EMPTY_CACHE_FAILURE_MESSAGE;
      case OfflineFailure():
        return OFFLINE_FAILURE_MESSAGE;
      default:
        return "Unexpected Error please try again late";
    }
  }
}

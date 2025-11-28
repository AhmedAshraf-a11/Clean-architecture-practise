import 'package:bloc/bloc.dart';
import 'package:clean_arch_posts_app/core/errors/failures.dart';
import 'package:clean_arch_posts_app/core/strings/failure.dart';
import 'package:clean_arch_posts_app/core/strings/messages.dart';
import 'package:clean_arch_posts_app/features/posts/domain/entities/posts.dart';
import 'package:clean_arch_posts_app/features/posts/domain/usecases/add_post.dart';
import 'package:clean_arch_posts_app/features/posts/domain/usecases/delete_post.dart';
import 'package:clean_arch_posts_app/features/posts/domain/usecases/update_post.dart';
import 'package:equatable/equatable.dart';

part 'add_update_delete_post_event.dart';
part 'add_update_delete_post_state.dart';

class AddUpdateDeletePostBloc
    extends Bloc<AddUpdateDeletePostEvent, AddUpdateDeletePostState> {
  final AddPostUsecase addPostUsecase;
  final UpdatePostUsecase updatePostUsecase;
  final DeletePostUsecase deletePostUsecase;
  AddUpdateDeletePostBloc({
    required this.addPostUsecase,
    required this.updatePostUsecase,
    required this.deletePostUsecase,
  }) : super(AddUpdateDeletePostInitial()) {
    on<AddUpdateDeletePostEvent>((event, emit) async {
      if (event is AddPostEvent) {
        await _handleOperation(
          emit: emit,
          operation: () => addPostUsecase.call(event.post),
          successMessage: ADD_SUCCESS_MESSAGE,
        );
      } else if (event is UpdatePostEvent) {
        await _handleOperation(
          emit: emit,
          operation: () => updatePostUsecase.call(event.post),
          successMessage: UPDATE_SUCCESS_MESSAGE,
        );
      } else if (event is DeletePostEvent) {
        await _handleOperation(
          emit: emit,
          operation: () => deletePostUsecase.call(event.postId),
          successMessage: DELETE_SUCCESS_MESSAGE,
        );
      }
    });
  }

  Future<void> _handleOperation({
    required Emitter<AddUpdateDeletePostState> emit,
    required Future<dynamic> Function() operation,
    required String successMessage,
  }) async {
    emit(LoadingAddUpdateDeletePostState());
    final failureOrDoneMessage = await operation();
    failureOrDoneMessage.fold(
      (failure) => _emitError(emit, failure),
      (_) => _emitSuccess(emit, successMessage),
    );
  }

  void _emitError(Emitter<AddUpdateDeletePostState> emit, Failure failure) {
    emit(ErrorAddUpdateDeletePostState(message: _mapFailureToMessage(failure)));
  }

  void _emitSuccess(Emitter<AddUpdateDeletePostState> emit, String message) {
    emit(MessageAddUpdateDeletePostState(message: message));
  }

  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case ServerFailure():
        return SERVER_FAILURE_MESSAGE;
      case OfflineFailure():
        return OFFLINE_FAILURE_MESSAGE;
      default:
        return "Unexpected Error please try again late";
    }
  }
}

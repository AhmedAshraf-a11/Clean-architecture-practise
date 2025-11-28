import 'package:clean_arch_posts_app/core/utils/snack_bar_message.dart';
import 'package:clean_arch_posts_app/core/widgets/loading_widget.dart';
import 'package:clean_arch_posts_app/features/posts/domain/entities/posts.dart';
import 'package:clean_arch_posts_app/features/posts/presentation/bloc/add_update_delete_post/add_update_delete_post_bloc.dart';
import 'package:clean_arch_posts_app/features/posts/presentation/pages/posts_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PostAddUpdatePage extends StatelessWidget {
  final Post? post;
  final bool isUpdatePost;
  const PostAddUpdatePage({this.post, required this.isUpdatePost, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(isUpdatePost ? "Edit Post" : "Add Post")),
      body: _buildBody(),
    );
  }
}

Widget _buildBody() {
  return Center(
    child: Padding(
      padding: EdgeInsets.all(10),
      child: BlocConsumer<AddUpdateDeletePostBloc, AddUpdateDeletePostState>(
        listener: (context, state) {
          if (state is MessageAddUpdateDeletePostState) {
            SnackBarMessage().showSuccessSnackBar(
              context: context,
              message: state.message,
            );
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (_) => PostsPage()),
              (route) => false,
            );
          } else if (state is ErrorAddUpdateDeletePostState) {
            SnackBarMessage().showErrorSnackBar(
              context: context,
              message: state.message,
            );
          }
        },
        builder: (context, state) {
          if (state is LoadingAddUpdateDeletePostState) {
            return LoadingWidget();
          } else {
            return SizedBox(child: Text("data"));
            // return FormWidget(
            //   isUpdatePost: isUpdatePost,
            //   post: isUpdatePost ? post : null,
            // );
          }
        },
      ),
    ),
  );
}

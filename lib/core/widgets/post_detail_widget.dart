import 'package:clean_arch_posts_app/core/utils/snack_bar_message.dart';
import 'package:clean_arch_posts_app/core/widgets/delete_dialog.dart';
import 'package:clean_arch_posts_app/core/widgets/loading_widget.dart';
import 'package:clean_arch_posts_app/features/posts/domain/entities/posts.dart';
import 'package:clean_arch_posts_app/features/posts/presentation/bloc/add_update_delete_post/add_update_delete_post_bloc.dart';
import 'package:clean_arch_posts_app/features/posts/presentation/pages/post_add_update_page.dart';
import 'package:clean_arch_posts_app/features/posts/presentation/pages/posts_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PostDetailWidget extends StatelessWidget {
  final Post post;
  const PostDetailWidget({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(10),
      child: Column(
        children: [
          Text(
            post.title,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Divider(height: 50),
          Text(post.body, style: TextStyle(fontSize: 16)),
          Divider(height: 50),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          PostAddUpdatePage(isUpdatePost: true, post: post),
                    ),
                  );
                },
                label: Text("Edit"),
                icon: Icon(Icons.edit),
              ),
              ElevatedButton.icon(
                onPressed: () {
                  deleteDialog(context);
                },
                label: Text("Delete"),
                icon: Icon(Icons.delete_outline),
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.all(Colors.redAccent),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void deleteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return BlocConsumer<AddUpdateDeletePostBloc, AddUpdateDeletePostState>(
          listener: (context, state) {
            if (state is MessageAddUpdateDeletePostState) {
              SnackBarMessage().showSuccessSnackBar(
                message: state.message,
                context: context,
              );
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => PostsPage()),
                (route) => false,
              );
            } else if (state is ErrorAddUpdateDeletePostState) {
              Navigator.of(context).pop();
              SnackBarMessage().showErrorSnackBar(
                message: state.message,
                context: context,
              );
            }
          },
          builder: (context, state) {
            if (state is LoadingAddUpdateDeletePostState) {
              return AlertDialog(title: LoadingWidget());
            }
            return DeleteDialog(postId: post.id!);
          },
        );
      },
    );
  }
}

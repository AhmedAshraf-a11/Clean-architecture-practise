import 'package:clean_arch_posts_app/core/widgets/loading_widget.dart';
import 'package:clean_arch_posts_app/core/widgets/message_display_widget.dart';
import 'package:clean_arch_posts_app/core/widgets/post_list_widget.dart';
import 'package:clean_arch_posts_app/features/posts/presentation/bloc/posts/posts_bloc.dart';
import 'package:clean_arch_posts_app/features/posts/presentation/pages/post_add_update_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PostsPage extends StatelessWidget {
  const PostsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Posts")),
      body: _buildBody(),
      floatingActionButton: IconButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => PostAddUpdatePage(isUpdatePost: false),
            ),
          );
        },
        icon: Icon(Icons.add),
      ),
    );
  }

  Widget _buildBody() {
    return Padding(
      padding: EdgeInsets.all(10),
      child: BlocBuilder<PostsBloc, PostsState>(
        builder: (context, state) {
          if (state is LoadingPostsState) {
            return LoadingWidget();
          } else if (state is LoadedPostsState) {
            return RefreshIndicator(
              onRefresh: () => _onRefresh(context),
              child: PostListWidget(posts: state.posts),
            );
          } else if (state is ErrorPostsState) {
            return MessageDisplayWidget(message: state.message);
          } else {
            return LoadingWidget();
          }
        },
      ),
    );
  }
}

Future<void> _onRefresh(BuildContext context) async {
  BlocProvider.of<PostsBloc>(context).add(RefreshAllPostsEvent());
}

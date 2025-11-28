import 'package:clean_arch_posts_app/core/widgets/post_detail_widget.dart';
import 'package:clean_arch_posts_app/features/posts/domain/entities/posts.dart';
import 'package:flutter/material.dart';

class PostDetailsPage extends StatelessWidget {
  final Post post;

  const PostDetailsPage({super.key, required this.post});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Post Detail")),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(10),
          child: PostDetailWidget(post: post),
        ),
      ),
    );
  }
}

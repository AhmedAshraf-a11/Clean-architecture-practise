import 'package:clean_arch_posts_app/core/widgets/text_form_field_widget.dart';
import 'package:clean_arch_posts_app/features/posts/domain/entities/posts.dart';
import 'package:clean_arch_posts_app/features/posts/presentation/bloc/add_update_delete_post/add_update_delete_post_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FormWidget extends StatefulWidget {
  final bool isUpdatePost;
  final Post? post;
  const FormWidget({super.key, required this.isUpdatePost, this.post});

  @override
  State<FormWidget> createState() => _FormWidgetState();
}

class _FormWidgetState extends State<FormWidget> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _bodyController = TextEditingController();
  @override
  void initState() {
    if (widget.isUpdatePost) {
      _titleController.text = widget.post!.title;
      _bodyController.text = widget.post!.body;
    }
    super.initState();
  }

  void validateFormThenAddOrUpdatePost() {
    final isValid = _formKey.currentState!.validate();
    if (isValid) {
      final Post post = Post(
        title: _titleController.text,
        body: _bodyController.text,
        id: widget.isUpdatePost ? widget.post!.id : 0,
      );
      if (widget.isUpdatePost) {
        BlocProvider.of<AddUpdateDeletePostBloc>(
          context,
        ).add(UpdatePostEvent(post: post));
      } else {
        BlocProvider.of<AddUpdateDeletePostBloc>(
          context,
        ).add(AddPostEvent(post: post));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Form field title
          TextFormFieldWidget(
            controller: _titleController,
            multilines: false,
            name: "Title",
          ),
          TextFormFieldWidget(
            controller: _bodyController,
            multilines: true,
            name: "Body",
          ),
          ElevatedButton.icon(
            onPressed: validateFormThenAddOrUpdatePost,
            label: Text(widget.isUpdatePost ? "Update" : "Add"),
            icon: widget.isUpdatePost ? Icon(Icons.edit) : Icon(Icons.add),
          ),
          // Form field body
          // Submit button
        ],
      ),
    );
  }
}

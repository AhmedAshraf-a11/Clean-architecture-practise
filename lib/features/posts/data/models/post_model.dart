// import 'dart:convert';
import 'package:clean_arch_posts_app/features/posts/domain/entities/posts.dart';

// PostModel postModelFromJson(String str) => PostModel.fromJson(json.decode(str));

// String postModelToJson(PostModel data) => json.encode(data.toJson());

class PostModel extends Post {
  const PostModel({required super.title, required super.body, super.id});

  factory PostModel.fromJson(Map<String, dynamic> json) =>
      PostModel(id: json["id"], title: json["title"], body: json["body"]);

  Map<String, dynamic> toJson() => {"id": id, "title": title, "body": body};
}

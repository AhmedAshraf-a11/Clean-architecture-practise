import 'dart:convert';

import 'package:clean_arch_posts_app/core/errors/exceptions.dart';
import 'package:clean_arch_posts_app/features/posts/data/models/post_model.dart';
import 'package:clean_arch_posts_app/features/posts/domain/entities/posts.dart';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;

abstract class PostRemoteDatasource {
  Future<List<PostModel>> getAllPosts();
  Future<Unit> deletePost(int postID);
  Future<Unit> updatePost(Post post);
  Future<Unit> addPost(Post post);
}

const BASE_URL = "https://jsonplaceholder.typicode.com";

class PostRemoteDatasourceImpl implements PostRemoteDatasource {
  final http.Client client;

  PostRemoteDatasourceImpl({required this.client});
  @override
  Future<List<PostModel>> getAllPosts() async {
    final response = await client.get(
      Uri.parse("$BASE_URL/posts/"),
      headers: {"Content-Type": "application/json"},
    );
    if (response.statusCode == 200) {
      final List decodedJson = json.decode(response.body) as List;
      final List<PostModel> postModels = decodedJson
          .map<PostModel>((jsonPostModel) => PostModel.fromJson(jsonPostModel))
          .toList();
      return postModels;
    } else {
      throw ServerException();
    }
  }

  @override
  Future<Unit> addPost(Post post) async {
    final body = {"title": post.title, "body": post.body};
    final response = await client.post(
      Uri.parse("$BASE_URL/posts/"),
      body: body,
    );
    if (response.statusCode == 201) {
      return Future.value(unit);
    } else {
      throw ServerException();
    }
  }

  @override
  Future<Unit> deletePost(int postID) async {
    final response = await client.delete(
      Uri.parse("$BASE_URL/posts/$postID"),
      headers: {"Content-Type": "application/json"},
    );
    if (response.statusCode == 200) {
      return Future.value(unit);
    } else {
      throw ServerException();
    }
  }

  @override
  Future<Unit> updatePost(Post post) async {
    final postId = post.id.toString();
    final body = {"title": post.title, "body": post.body};
    final response = await client.patch(
      Uri.parse("$BASE_URL/posts/$postId"),
      body: body,
    );
    if (response.statusCode == 201) {
      return Future.value(unit);
    } else {
      throw ServerException();
    }
  }
}

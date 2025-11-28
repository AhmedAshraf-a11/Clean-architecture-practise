import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Features - Posts
import 'package:clean_arch_posts_app/features/posts/data/datasources/post_local_datasource.dart';
import 'package:clean_arch_posts_app/features/posts/data/datasources/post_remote_datasource.dart';
import 'package:clean_arch_posts_app/features/posts/data/repos/post_repo_impl.dart';
import 'package:clean_arch_posts_app/features/posts/domain/repos/posts_repo.dart';
import 'package:clean_arch_posts_app/features/posts/domain/usecases/add_post.dart';
import 'package:clean_arch_posts_app/features/posts/domain/usecases/delete_post.dart';
import 'package:clean_arch_posts_app/features/posts/domain/usecases/get_all_posts.dart';
import 'package:clean_arch_posts_app/features/posts/domain/usecases/update_post.dart';
import 'package:clean_arch_posts_app/features/posts/presentation/bloc/add_update_delete_post/add_update_delete_post_bloc.dart';
import 'package:clean_arch_posts_app/features/posts/presentation/bloc/posts/posts_bloc.dart';

// Core
import 'package:clean_arch_posts_app/core/network/network_info.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Bloc
  sl.registerFactory(() => PostsBloc(getAllPostsUsecase: sl()));
  sl.registerFactory(
    () => AddUpdateDeletePostBloc(
      addPostUsecase: sl(),
      updatePostUsecase: sl(),
      deletePostUsecase: sl(),
    ),
  );

  // Usecases
  sl.registerLazySingleton(() => GetAllPostsUsecase(sl()));
  sl.registerLazySingleton(() => AddPostUsecase(sl()));
  sl.registerLazySingleton(() => UpdatePostUsecase(sl()));
  sl.registerLazySingleton(() => DeletePostUsecase(sl()));

  // Repos
  sl.registerLazySingleton<PostsRepo>(
    () => PostRepoImpl(
      networkInfo: sl(),
      remoteDatasource: sl(),
      localDatasource: sl(),
    ),
  );

  // Datasources
  sl.registerLazySingleton<PostRemoteDatasource>(
    () => PostRemoteDatasourceImpl(client: sl()),
  );
  sl.registerLazySingleton<PostLocalDatasource>(
    () => PostLocalDatasourceImpl(sharedPreferences: sl()),
  );

  // Core
  sl.registerLazySingleton<NetworkInfo>(
    () => NetworkInfoImpl(connectionChecker: sl()),
  );

  // External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  sl.registerLazySingleton(() => http.Client());
  sl.registerLazySingleton(() => InternetConnectionChecker.instance);
}

import 'package:get_it/get_it.dart';
import 'package:provider_architectrue/core/services/api.dart';
import 'package:provider_architectrue/core/services/authentication_service.dart';
import 'package:provider_architectrue/core/services/posts_service.dart';
import 'package:provider_architectrue/core/viewmodels/base_model.dart';
import 'package:provider_architectrue/core/viewmodels/comments_model.dart';
import 'package:provider_architectrue/core/viewmodels/home_model.dart';
import 'package:provider_architectrue/core/viewmodels/login_model.dart';

GetIt locator = GetIt.instance;

void setupLocator() {
  locator.registerLazySingleton(() => AuthenticationService());
  locator.registerLazySingleton(() => Api());

  locator.registerLazySingleton(() => LoginModel());
  locator.registerLazySingleton(() => HomeModel());
  locator.registerLazySingleton(() => BaseModel());
  locator.registerLazySingleton(() => CommentsModel());
  locator.registerLazySingleton(() => PostsService());
}

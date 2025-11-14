import 'package:get_it/get_it.dart';
import 'package:scopemodel_architecture/models/base_model.dart';
import 'package:scopemodel_architecture/models/home_model.dart';
import 'package:scopemodel_architecture/models/success_model.dart';
import 'package:scopemodel_architecture/services/storage_service.dart';

GetIt locator = GetIt.asNewInstance();

void setupLocator() {
  // Register services
  locator.registerLazySingleton<StorageService>(() => StorageService());

  // Register models
  locator.registerFactory<HomeModel>(() => HomeModel());
  locator.registerFactory<SuccessModel>(() => SuccessModel());
  locator.registerFactory<BaseModel>(() => BaseModel());
}

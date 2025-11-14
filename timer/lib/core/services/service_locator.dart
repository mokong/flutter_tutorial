import 'package:get_it/get_it.dart';
import 'package:timer/core/services/storage_service/shared_preferences_storage.dart';
import 'package:timer/core/services/storage_service/storage_service.dart';
import 'package:timer/ui/views/timer_age/timer_page_logic.dart';

final getIt = GetIt.instance;

void setupGetIt() {
  getIt.registerLazySingleton<StorageService>(() => SharedPreferencesStorage());
  getIt.registerLazySingleton<TimerPageManager>(() => TimerPageManager());
}

import 'package:flutter/cupertino.dart';
import 'package:timer/core/services/service_locator.dart';
import 'package:timer/core/services/storage_service/storage_service.dart';

class TimeLeftNotifier extends ValueNotifier<String> {
  final int _currentTimeLeft = 0;
  final _storageService = getIt<StorageService>();

  TimeLeftNotifier() : super('00:00');


  void pause() {
    _storageService.saveTimeLeft(_currentTimeLeft);
  }
}

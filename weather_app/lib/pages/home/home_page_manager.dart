import 'package:flutter/widgets.dart';
import 'package:weather_app/services/local_storage.dart';
import 'package:weather_app/services/service_locator.dart';
import 'package:weather_app/services/web_api.dart';

class HomePageManager {
  late WebApi _webApi;
  late LocalStorage _localStorage;

  HomePageManager({WebApi? webApi, LocalStorage? storage}) {
    _webApi = webApi ?? getIt<WebApi>();
    _localStorage = storage ?? getIt<LocalStorage>();
  }

  final loadingNotifier = ValueNotifier<LoadingStatus>(const Loading());
  final temperatureNotifier = ValueNotifier<String>('');
  final buttonNotifier = ValueNotifier<String>('℃');

  late int _temperature;

  Future<void> loadWeather() async {
    loadingNotifier.value = const Loading();
    final isCelsius = _localStorage.isCelsius;
    buttonNotifier.value = isCelsius ? '℃' : '℉';
    try {
      final weather = await _webApi.getWeather(
        latitude: 106.9057,
        longitude: 47.8864,
      );
      _temperature = weather.temperature;
      final temperature = isCelsius
          ? _temperature
          : _converToFahrehit(_temperature);
      temperatureNotifier.value = '$temperature°';
      loadingNotifier.value = LoadingSuccess(weather: weather.description);
    } catch (e) {
      print(e);
      loadingNotifier.value = const LoadingError(
        'There was an error loading the weather',
      );
    }
  }

  int _converToFahrehit(int celsius) {
    return (celsius * 9 / 5 + 32).toInt();
  }

  void convertTemperature() {
    final isCelsius = !_localStorage.isCelsius;
    _localStorage.setIsCelsius(isCelsius);
    final temperature = (isCelsius)
        ? _temperature
        : _converToFahrehit(_temperature);
    temperatureNotifier.value = '$temperature°';
    buttonNotifier.value = isCelsius ? '℃' : '℉';
  }
}

sealed class LoadingStatus {
  const LoadingStatus();
}

class Loading extends LoadingStatus {
  const Loading();
}

class LoadingError extends LoadingStatus {
  const LoadingError(this.message);
  final String message;
}

class LoadingSuccess extends LoadingStatus {
  const LoadingSuccess({required this.weather});

  final String weather;
}

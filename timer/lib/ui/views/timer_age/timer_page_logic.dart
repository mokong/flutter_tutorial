import 'package:flutter/cupertino.dart';

class TimerPageManager {
  final timeLeftNotifier = TimerLeftNotifier();
  final buttonNotifier = ValueNotifier<ButtonState>(ButtonState.initial);

  void initTimerState() {

  }

  void start() {

  }

  void pause() {

  }

  void reset() {
    
  }

  void dispose() {
    
  }
}

enum ButtonState { initial, started, paused, finished }

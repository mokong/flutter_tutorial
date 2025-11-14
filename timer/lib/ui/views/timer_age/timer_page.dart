import 'package:flutter/material.dart';
import 'package:timer/core/services/service_locator.dart';
import 'package:timer/ui/views/timer_age/timer_page_logic.dart';
import 'package:timer/ui/widgets/buttons_container.dart';
import 'package:timer/ui/widgets/timer_text.dart';

class TimerPage extends StatefulWidget {
  const TimerPage({super.key});

  @override
  State<TimerPage> createState() => _TimerPageState();
}

class _TimerPageState extends State<TimerPage> {
  final stateManager = getIt<TimerPageManager>();

  @override
  void initState() {
    stateManager.initTimerState();
    super.initState();
  }

  @override
  void dispose() {
    stateManager.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Timer App')),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [TimerText(), SizedBox(height: 20), ButtonsContainer()],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_architectrue/core/models/user.dart';
import 'package:provider_architectrue/core/services/authentication_service.dart';
import 'package:provider_architectrue/locator.dart';
import 'package:provider_architectrue/ui/shared/router.dart';

void main() {
  setupLocator();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamProvider<User>(
      create: (context) =>
          locator<AuthenticationService>().userStreamController.stream,
      initialData: User.initial(),
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(),
        initialRoute: 'login',
        onGenerateRoute: CustomRouter.generateRoute,
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider_architectrue/core/models/post.dart';
import 'package:provider_architectrue/ui/views/home_view.dart';
import 'package:provider_architectrue/ui/views/login_view.dart';
import 'package:provider_architectrue/ui/views/post_view.dart';

class CustomRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => HomeView());
      case 'login':
        return MaterialPageRoute(builder: (_) => LoginView());
      case 'post':
        return MaterialPageRoute(
          builder: (_) => PostView(post: settings.arguments as Post),
        );
      default:
        return MaterialPageRoute(
          builder: (_) {
            return Scaffold(
              body: Center(
                child: Text('No route defined for ${settings.name}'),
              ),
            );
          },
        );
    }
  }
}

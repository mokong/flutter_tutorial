import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_architectrue/core/models/user.dart';
import 'package:provider_architectrue/core/viewmodels/login_model.dart';
import 'package:provider_architectrue/core/viewmodels/viewstate.dart';
import 'package:provider_architectrue/locator.dart';
import 'package:provider_architectrue/ui/shared/app_colors.dart';
import 'package:provider_architectrue/ui/views/base_view.dart';
import 'package:provider_architectrue/ui/widgets/login_headers.dart';

class LoginView extends StatefulWidget {
  LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BaseView<LoginModel>(
      builder: (context, model, child) => Scaffold(
        backgroundColor: backgroundColor,
        body: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            LoginHeader(
              controller: controller,
              validationMessage: model.errorMessage,
            ),
            model.state == ViewState.Busy
                ? CircularProgressIndicator()
                : TextButton(
                    onPressed: () async {
                      var loginSuccess = await model.login(controller.text);
                      if (loginSuccess) {
                        if (mounted) {
                          Navigator.pushNamed(context, '/');
                        }
                      }
                    },
                    child: Text('Login', style: TextStyle(color: Colors.black)),
                  ),
          ],
        ),
      ),
    );
  }
}

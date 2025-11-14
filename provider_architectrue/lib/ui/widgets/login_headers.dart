import 'package:flutter/material.dart';
import 'package:provider_architectrue/ui/shared/text_styles.dart';
import 'package:provider_architectrue/ui/shared/ui_helpers.dart';

class LoginHeader extends StatelessWidget {
  final TextEditingController controller;
  final String? validationMessage;

  const LoginHeader({
    super.key,
    required this.controller,
    this.validationMessage,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Login', style: headerStyle),
        UiHelpers.verticalSpaceSmall(),
        Text('Enter a number between 1 - 10', style: subHeaderStyle),
        LoginTextField(controller: controller),
        validationMessage != null
            ? Text(validationMessage!, style: TextStyle(color: Colors.red))
            : Container(),
      ],
    );
  }
}

class LoginTextField extends StatelessWidget {
  final TextEditingController controller;
  const LoginTextField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15.0),
      margin: EdgeInsets.symmetric(horizontal: 15.0, vertical: 15.0),
      height: 50.0,
      alignment: Alignment.centerLeft,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: TextField(
        controller: controller,
        decoration: InputDecoration.collapsed(hintText: 'User Id'),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:scopemodel_architecture/models/success_model.dart';
import 'package:scopemodel_architecture/views/base_view.dart';

class SuccessView extends StatelessWidget {
  final String title;
  const SuccessView({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return BaseView<SuccessModel>(
      builder: (context, child, model) {
        return Scaffold(body: Center(child: Text(model.title)));
      },
      onModelReadsy: (model) => model.fetchDuplicatedText(title),
    );
  }
}

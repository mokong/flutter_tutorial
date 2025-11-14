import 'package:flutter/material.dart';
import 'package:scopemodel_architecture/models/home_model.dart';
import 'package:scopemodel_architecture/views/base_view.dart';

class Template extends StatelessWidget {
  const Template({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<HomeModel>(
      builder: (context, child, model) {
        return Scaffold(body: Center(child: Text(this.runtimeType.toString())));
      },
    );
  }
}

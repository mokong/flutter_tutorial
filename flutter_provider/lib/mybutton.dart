import 'package:flutter/material.dart';
import 'package:flutter_provider/mymodel.dart';
import 'package:provider/provider.dart';

class MyButton extends StatelessWidget {
  const MyButton({super.key});

  @override
  Widget build(BuildContext context) {
    final myModel = Provider.of<MyModel>(context, listen: false);

    return ElevatedButton(
      child: Text('Do something'),
      onPressed: () {
        myModel.doSomething();
      },
    );
  }
}

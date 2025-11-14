import 'package:flutter/material.dart';
import 'package:flutter_provider/mybutton.dart';
import 'package:flutter_provider/mymodel.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  Future<MyModel> someAsyncFunctionToGetMyModel() async {
    await Future.delayed(const Duration(seconds: 2));
    return MyModel(someValue: 'new data');
  }

  Stream<MyModel> getStreamOfMyModel() {
    return Stream.periodic(const Duration(seconds: 1), (count) {
      return MyModel(someValue: 'new data $count');
    }).take(10);
  }

  @override
  Widget build(BuildContext context) {
    return StreamProvider<MyModel>(
      create: (context) => getStreamOfMyModel(),
      initialData: MyModel(someValue: 'default value'),
      child: MaterialApp(
        home: Scaffold(
          appBar: AppBar(title: const Text('My App')),
          body: Row(
            children: [
              Container(
                padding: EdgeInsets.all(20),
                color: Colors.green[200],
                child: MyButton(),
              ),

              Container(
                padding: EdgeInsets.all(35),
                color: Colors.blue[200],
                child: Consumer<MyModel>(
                  builder: (context, model, child) => Text(model.someValue),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

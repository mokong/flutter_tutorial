import 'package:flutter/material.dart';

class MyModel {
  MyModel({required this.someValue});
  String someValue = 'Hello';
  Future<void> doSomething() async {
    // await Future.delayed(const Duration(seconds: 2));
    someValue = 'Goodbye';
    print(someValue);
  }
}

// class MyModel with ChangeNotifier {
//   String someValue = 'Hello';

//   void doSomething() {
//     someValue = 'Goodbye';
//     print(someValue);
//     notifyListeners();
//   }
// }

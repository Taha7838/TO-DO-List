import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:to_do/todo.dart';

void main() async {

  await Hive.initFlutter();
  var box = await Hive.openBox('mybox');


  runApp(const TODO());
}

class TODO extends StatelessWidget {
  const TODO({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(primaryColor: const Color.fromARGB(255, 240, 181, 160)),
      debugShowCheckedModeBanner: false,
      home: TodoPage(),
    );
  }
}
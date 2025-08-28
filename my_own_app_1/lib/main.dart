import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:my_own_app_1/pages/home_page.dart';

void main() async{
  await Hive.initFlutter();

  var box = await Hive.openBox('mybox');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color.fromARGB(255, 239, 212, 255), // violet-100
              Color(0xFFFDF2F8), // pink-50
              Color.fromARGB(255, 251, 237, 220), // orange-100
            ]
          )
        ),
        child: const HomePage()),
    );
  }
}
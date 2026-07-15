import 'package:flutter/material.dart';
import 'package:luxury/pages/home_page.dart';

void main() {
  runApp(const Luxury());
}

class Luxury extends StatelessWidget {
  const Luxury({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      scaffoldBackgroundColor: Colors.white
    ),
    home: HomePage(),
    );
  }
}

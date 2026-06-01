import 'package:flutter/material.dart';

void main() {
  runApp(App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "GoMoon",
      theme: ThemeData(
        scaffoldBackgroundColor: Color.fromARGB(31, 31, 31, 100),
      ),
      home: Scaffold(),
    );
  }
}

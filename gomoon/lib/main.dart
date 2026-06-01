import 'package:flutter/material.dart';
import 'package:gomoon/pages/home.dart';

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
        scaffoldBackgroundColor: Color.fromARGB(210, 109, 109, 111),
      ),
      home: HomePage(),
    );
  }
}

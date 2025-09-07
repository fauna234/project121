import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => splash_screen(),
        '/login': (context) => Loginin_screen(),
        '/home': (context) => Main_screen(),
        '/signup': (context) => SignUp_screen(),
        '/profile': (context) => profile(),
        '/Aprofile': (context) => AnotherProfile(),
      },
    );
  }
}
  
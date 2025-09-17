import 'package:flutter/material.dart';
import 'package:flutter_provider_example/views/main_mpg_view.dart';

//
// Need the main, which will run the app, providing the main stateless widget
//
void main() {
  runApp(const MyApp());
}

/// MyApp - the main stateless widget. It sets up the
///         views used in this simple application.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application and launches the
  // main view --> MyHomePge
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MainMPGPage(title: 'Flutter Demo - MVP'),
    );
  }
}

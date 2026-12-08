import 'package:flutter/material.dart';
import 'screens/number_generator_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Number Generator',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Number Generator'),
          centerTitle: true,
        ),
        body: const NumberGeneratorScreen(),
      ),
    );
  }
}
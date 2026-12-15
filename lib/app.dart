import 'package:flutter/material.dart';

class WireremitApp extends StatelessWidget {
  const WireremitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Wireremit',
      home: const Scaffold(body: Center(child: Text('Wireremit App'))),
    );
  }
}

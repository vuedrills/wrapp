import 'package:flutter/material.dart';
import 'package:wrapp_ui/wrapp_ui.dart';

class WireremitApp extends StatelessWidget {
  const WireremitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Wireremit',
      theme: appTheme(Brightness.light),
      darkTheme: appTheme(Brightness.dark),
      home: const Scaffold(body: Center(child: _Hello())),
    );
  }
}

class _Hello extends StatelessWidget {
  const _Hello();

  @override
  Widget build(BuildContext context) =>
      Text('Wrapp', style: context.text.headlineLarge);
}

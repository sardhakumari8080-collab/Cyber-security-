import 'package:flutter/material.dart';
import 'theme.dart';
import 'home_shell.dart';

void main() => runApp(const CentralUIApp());

class CentralUIApp extends StatelessWidget {
  const CentralUIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Safe UI Showcase',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      home: const HomeShell(),
    );
  }
}

import 'package:flutter/material.dart';
import 'ui/login/login_page.dart';

void main() {
  runApp(CheckmateApp());
}

class CheckmateApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Checkmate App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: LoginPage(), // Começa pela tela de login
    );
  }
}

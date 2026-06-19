import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage(this._nome, {super.key});

  final String _nome;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pagina inicial')),
      body: Center(
        child: SingleChildScrollView(
          child: Column(children: [Text('Seja Bem-vindo(a) $_nome')]),
        ),
      ),
    );
  }
}

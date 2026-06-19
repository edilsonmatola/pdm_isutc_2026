import 'package:flutter/material.dart';

import 'home_page.dart';

class CreateAccountPage extends StatelessWidget {
  const CreateAccountPage({super.key});

  void navegarParaHome(BuildContext context, String nome) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => HomePage(nome)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            children: [
              Text(
                'Criar Conta',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.w700),
              ),
              SizedBox(height: 16),
              TextFormField(decoration: InputDecoration(labelText: 'Email')),
              SizedBox(height: 16),
              TextFormField(
                decoration: InputDecoration(labelText: 'Palavra-passe'),
              ),
              SizedBox(height: 16),
              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Confirmar Palavra-passe',
                ),
              ),
              SizedBox(height: 16),
              ElevatedButton(child: Text('Criar conta'), onPressed: () {}),
            ],
          ),
        ),
      ),
    );
  }
}

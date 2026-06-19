import 'package:explicacao_pdm/model/user_model.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage(this._user, {super.key});

  final UserModel _user;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pagina inicial')),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [Text('Seja Bem-vindo(a) ${_user.password}')],
          ),
        ),
      ),
    );
  }
}

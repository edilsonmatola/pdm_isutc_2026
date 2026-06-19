import 'package:explicacao_pdm/create_account_page.dart';
import 'package:explicacao_pdm/home_page.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final _chaveFormulario = GlobalKey<FormState>();

  void navegarParaHome({required BuildContext context, required String nome}) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => HomePage(nome)));
  }

  final _nome = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Form(
            key: _chaveFormulario,
            child: Column(
              children: [
                Text(
                  'Entrar',
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.w700),
                ),
                SizedBox(height: 16),
                TextFormField(
                  controller: _nome,
                  validator: (String? texto) {
                    if ((texto == null) || (texto.isEmpty)) {
                      return "Por favor insira um nome do usuario";
                    }
                    if (texto != "Admin") {
                      return "Nome do usuario nao encontrado";
                    }
                    return null;
                  },
                  decoration: InputDecoration(labelText: 'Utilizador'),
                ),
                SizedBox(height: 16),
                TextFormField(
                  //* VOSSO DOCENTE
                  validator: (String? texto) {
                    if ((texto == null) || (texto.isEmpty)) {
                      return "Por favor insira uma palavra-passe";
                    }
                    if (texto != "abcd") {
                      return "Palavra-passe invalida";
                    }
                    return null;
                  },
                  obscureText: true,
                  decoration: InputDecoration(labelText: 'Palavra-passe'),
                ),
                SizedBox(height: 16),
                ElevatedButton(
                  child: Text('Entrar'),
                  onPressed: () {
                    if (_chaveFormulario.currentState!.validate()) {
                      navegarParaHome(nome: _nome.text, context: context);
                    }
                  },
                ),
                SizedBox(height: 16),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CreateAccountPage(),
                      ),
                    );
                  },
                  child: Text('Ainda não tem uma conta? Crie uma!'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

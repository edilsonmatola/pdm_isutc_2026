import 'package:flutter/material.dart';

import '../models/products.dart';
import '../viewmodel/gestao_produtos.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final _chave = GlobalKey<FormState>();
  final nmrPessoas = TextEditingController();

  final gerirProduto = GestaoProdutos();
  int pessoas = 0;

  @override
  Widget build(BuildContext context) {
    final listaMenu = menu;
    return Scaffold(
      appBar: AppBar(title: const Text('MENU'), centerTitle: true),
      body: SingleChildScrollView(
        child: Form(
          key: _chave,
          child: Column(
            children: [
              // Listar menu de produtos
              for (var i = 0; i < listaMenu.length; i++)
                ListTile(
                  onTap: () {
                    setState(() {
                      gerirProduto.adicionarProduto(listaMenu[i]);
                    });
                  },
                  title: Text(listaMenu[i].nome),
                  trailing: Text(
                    '${listaMenu[i].preco.toStringAsFixed(2)}MT',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),

              SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Divider(thickness: 2),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Numero de Itens: ', style: TextStyle(fontSize: 16)),
                    Text(
                      '${gerirProduto.lista.length}',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16),
              //* Numero de Pessoas na mesa
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(
                      flex: 4,
                      child: TextFormField(
                        controller: nmrPessoas,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'Insira o numero de pessoas';
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          label: Text(
                            'Numero de pessoas',
                            style: TextStyle(fontSize: 16),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        pessoas.toString(),
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16),
              //* Numero de Itens
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    try {
                      if (nmrPessoas.text.isNotEmpty) {
                        pessoas = int.parse(nmrPessoas.text);
                      }
                    } catch (e) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          duration: Duration(seconds: 3),
                          content: Text('Insira um numero maior que zero.'),
                        ),
                      );
                    }
                  });
                },
                child: Text('Contabilizar'),
              ),
              SizedBox(height: 16),
              if (pessoas > 0)
                Column(
                  children: [
                    //* Total a pagar
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Total: ', style: TextStyle(fontSize: 16)),
                          Text(
                            '${gerirProduto.total()}MT (IVA incluso - 16%)',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 16),
                    //* Total a pagar por pessoa
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Total por pessoa: ',

                            style: TextStyle(fontSize: 16),
                          ),
                          Text(
                            '${gerirProduto.totalPorPessoa(pessoas).toStringAsFixed(2)}MT',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}

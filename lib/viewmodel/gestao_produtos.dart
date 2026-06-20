import 'package:flutter/foundation.dart';

import '../models/product_model.dart';

class GestaoProdutos {
  final List<ProductModel> _lista = [];

  List<ProductModel> get lista => _lista;

  void adicionarProduto(ProductModel product) {
    _lista.add(product);
    debugPrint('PRODUTO ADICIONADO: ${_lista.toString()}');
  }

  //Calcular total dos produtos pedidos
  double total() {
    double t = 0;
    // for (var produto in _lista) {
    //   t = t + produto.preco;
    // }
    for (var i = 0; i < _lista.length; i++) {
      t = t + _lista[i].preco;
    }

    // Valor total + IVA (16%)
    return t + (t * 0.16);
  }

  // Total a pagar por pessoa
  double totalPorPessoa(int pessoas) {
    if (pessoas <= 0) {
      return 0;
    } else {
      return total() / pessoas;
    }
  }
}

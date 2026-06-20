// ignore_for_file: unnecessary_getters_setters

class ProductModel {
  ProductModel(this._nome, this._preco);
  String _nome;
  double _preco;

  // Getters para levar os valores do nosso produto
  String get nome => _nome;
  double get preco => _preco;

  // Colocar/ Atribuir novos valores
  set nome(String value) => _nome = value;
  set preco(double value) => _preco = value;

  @override
  String toString() => 'Nome: $_nome, Preco: $_preco';
}

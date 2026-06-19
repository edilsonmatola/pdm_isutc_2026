// Objecto Utilizador para guardar valores
class UserModel {
  UserModel(this.nome, this.password);

  String nome;
  String password;

  @override
  String toString() {
    return 'Nome: $nome, Password: $password';
  }
}

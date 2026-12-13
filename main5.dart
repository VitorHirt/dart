void main () {
  criarLogin(passport: "123", email: "vitorhirt115@gmail.com", senha: "12345");
  criarLogin(passport: "123");
}

void criarLogin({required String passport, String? email, String? senha}) {
  print("=> : ${email == null ? "teste@gmail.com" : email}, ${senha == null ? "123" : senha}");
  print("=> : $passport");
}
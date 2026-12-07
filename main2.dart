void main() {
  List<int> numbers = [1, 2, 3, 4, 5];

  Set<String> nomes = {
    "John Doe",
    "idade",
    "São Paulo"
  };

  Map<String, String> pessoas = {
    "nome": "Vitor Hirt",
    "idade": "30",
    "experience": "teste",
  };

  Map<String, List<int>> book = {
    "Livro": numbers
  };

  Map<String, int> teste = Map<String, int>();

  teste['teste1'] = 20;
  teste['teste2'] = 30;
  teste['teste3'] = 40;

  print("Números originais: ${numbers[0]}");
  print("Números originais: ${[0,3,...numbers]}");
  print(nomes);
  print(pessoas["experience"]);
  print(teste["teste2"]);

  teste.forEach((i, items) {
    print('$i => $items');
  });

  book.forEach((i, items) {
    print('${items[0]}');
  });
}
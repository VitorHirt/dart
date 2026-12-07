late String resumoFormatado;

void main () {
  const nomePlataforma = "StreamCore";
  const valorHoraExtra = 2.5;
  final dataGeracao = DateTime.now();

  int horasIncluidas = 40;
  int horasConsumidas = 46;

  int horasExtras = horasConsumidas > horasIncluidas ? horasConsumidas - horasIncluidas : 0;
  double custoExtra = horasExtras * valorHoraExtra;

  num pontuacaoEngajamento = 8.75;

  String? cupomDesconto;
  print("Plataforma: ${cupomDesconto ?? "Nenhum cupom aplicado"}\n");

  resumoFormatado = """
    Plataforma: $nomePlataforma
    Horas Incluídas: $horasIncluidas
    Horas Consumidas: $horasConsumidas
    Horas Extras: $horasExtras
    Custo Extra: \$${custoExtra.toStringAsFixed(2)}
    Pontuação de Engajamento: $pontuacaoEngajamento
    Data de Geração: ${dataGeracao.toLocal()}
  """;

  print(resumoFormatado);

  bool planoAtivo = true;
  bool temHorasExtras = horasExtras > 0;

  String resumoPlano = """
    Plataforma: $nomePlataforma
    Horas Incluídas: $horasIncluidas
    Horas Consumidas: $horasConsumidas
    Horas Extras: $horasExtras
    Custo Extra: \$${custoExtra.toStringAsFixed(2)}
    Pontuação de Engajamento: $pontuacaoEngajamento
    Data de Geração: ${dataGeracao.toLocal()}
    Status do Plano: ${planoAtivo ? "Ativo" : "Inativo"}
    Tem Horas Extras: ${temHorasExtras ? "Sim" : "Não"};
  """; 

  print(resumoPlano);

  const tags = ['hd', 'offline'];
  // tags.add('4k'); // This line will cause an error because 'tags' is a const list and cannot be modified.
}
# Exercício Prático: Fundamentos de Dart

Este exercício reúne os principais conceitos vistos nas aulas:
* **Palavras-chave (Keywords)** e **variáveis**
* **Valor padrão (Default value)** e **Null Safety**
* **Modificador `late`**
* **`final` vs `const`**
* **Tipos integrados (Built-in types):** Números (`int`, `double`, `num`), `String` e `bool`

---

## Cenário: Resumo de Assinatura e Uso de Plataforma

Você vai montar o relatório de status de um usuário em uma plataforma de streaming (plano, consumo de horas, valor adicional e status).

### Requisitos

1. **Constantes e `final`:**
   * Crie uma constante em tempo de compilação (`const`) chamada `nomePlataforma` com o valor `'StreamCore'`.
   * Crie uma constante (`const`) chamada `valorHoraExtra` com o valor `2.5` (`double`).
   * Crie uma variável `final` chamada `dataGeracao` recebendo `DateTime.now()` (não pode ser `const` porque é avaliada em tempo de execução).

2. **Números (`int`, `double`, `num`):**
   * Declare `int horasIncluidas = 40;`.
   * Declare `int horasConsumidas = 46;`.
   * Calcule `int horasExtras` (se `horasConsumidas > horasIncluidas`, a diferença entre eles; caso contrário, `0`).
   * Calcule `double custoExtra = horasExtras * valorHoraExtra;`.
   * Declare uma variável do tipo `num` chamada `pontuacaoEngajamento` (que aceita tanto `int` quanto `double`) e atribua um valor decimal, como `8.75`.

3. **Valor padrão e Null Safety:**
   * Declare `String? cupomDesconto;` (anulável, sem atribuir valor inicial, assumindo o valor padrão `null`).
   * Ao exibir o cupom, use o operador `??` para mostrar `'Nenhum cupom aplicado'` caso seja `null`.

4. **Modificador `late`:**
   * Declare `late String resumoFormatado;` sem inicializar na declaração.
   * Inicialize `resumoFormatado` **apenas depois** de calcular os valores acima, montando um texto com interpolação de `String` (`$...` e `${...}`).

5. **Booleans e Strings:**
   * Crie `bool planoAtivo = true;` e `bool temHorasExtras = horasExtras > 0;`.
   * Monte uma `String` multilinhas (`'''...'''`) exibindo todos os dados no `print(...)`.

6. **Desafio extra de `const` e mutabilidade:**
   * Crie `const tags = ['hd', 'offline'];` e explique em um comentário no código o que acontece se você tentar executar `tags.add('4k');`.

---

## Esqueleto para Preencher

Copie o código abaixo para o [DartPad](https://dartpad.dev/) ou para o seu editor e complete os trechos marcados com `TODO`:

```dart
void main() {
  // 1. final e const
  // TODO: const nomePlataforma, const valorHoraExtra, final dataGeracao

  // 2. Números (int, double, num)
  int horasIncluidas = 40;
  int horasConsumidas = 46;
  // TODO: horasExtras, custoExtra, num pontuacaoEngajamento

  // 3. Null safety e valor padrão
  String? cupomDesconto;
  // TODO: usar ?? ao montar a saída

  // 4. Booleans
  bool planoAtivo = true;
  // TODO: bool temHorasExtras

  // 5. late e String
  late String resumoFormatado;
  // TODO: preencher resumoFormatado e imprimir

  // 6. Desafio extra
  // TODO: const tags = ['hd', 'offline']; e explicar o que ocorre ao tentar modificar
}
```

---

## Gabarito (Tente resolver antes de consultar)

```dart
void main() {
  // 1. final e const
  const String nomePlataforma = 'StreamCore';
  const double valorHoraExtra = 2.5;
  final DateTime dataGeracao = DateTime.now();

  // 2. Números (int, double, num)
  int horasIncluidas = 40;
  int horasConsumidas = 46;
  int horasExtras = horasConsumidas > horasIncluidas
      ? horasConsumidas - horasIncluidas
      : 0;
  double custoExtra = horasExtras * valorHoraExtra;
  num pontuacaoEngajamento = 8.75;

  // 3. Null safety e valor padrão
  String? cupomDesconto;
  String cupomExibido = cupomDesconto ?? 'Nenhum cupom aplicado';

  // 4. Booleans
  bool planoAtivo = true;
  bool temHorasExtras = horasExtras > 0;

  // 5. late e String
  late String resumoFormatado;
  resumoFormatado = '''
=== $nomePlataforma ===
Gerado em: $dataGeracao
Plano ativo: $planoAtivo
Horas incluídas: $horasIncluidas | Consumidas: $horasConsumidas
Possui horas extras: $temHorasExtras ($horasExtras h)
Custo extra: R\$ ${custoExtra.toStringAsFixed(2)}
Pontuação de engajamento: $pontuacaoEngajamento
Cupom: $cupomExibido
''';

  print(resumoFormatado);

  // 6. Desafio extra
  const List<String> tags = ['hd', 'offline'];
  // Se tentarmos executar tags.add('4k'), o Dart lançará uma exceção em tempo de execução
  // (UnsupportedError: Cannot add to an unmodifiable list), pois objetos 'const' são profundamente imutáveis.
  print('Tags do plano: $tags');
}
```
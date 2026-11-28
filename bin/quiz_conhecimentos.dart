
import 'dart:io';

// Função para solicitar o nome do jogador
String solicitarNome() {
  stdout.write('Digite seu nome: ');
  String nome = stdin.readLineSync() ?? '';

  while (nome.trim().isEmpty) {
    print('O nome não pode ficar vazio!');
    stdout.write('Digite seu nome: ');
    nome = stdin.readLineSync() ?? '';
  }

  return nome.trim();
}

// Função para exibir uma pergunta e suas alternativas
void exibirPergunta(Map<String, dynamic> pergunta, int numero) {
  print('\nPergunta $numero: ${pergunta['pergunta']}');

  for (String opcao in pergunta['opcoes']) {
    print(opcao);
  }
}

// Função para solicitar e validar a resposta
String solicitarResposta() {
  stdout.write('Sua resposta (A, B, C ou D): ');
  String resposta = stdin.readLineSync()?.trim().toUpperCase() ?? '';

  while (!['A', 'B', 'C', 'D'].contains(resposta)) {
    print('Resposta inválida! Digite A, B, C ou D.');
    stdout.write('Sua resposta: ');
    resposta = stdin.readLineSync()?.trim().toUpperCase() ?? '';
  }

  return resposta;
}

// Função para verificar se a resposta está correta
bool verificarResposta(String resposta, String correta) {
  return resposta == correta;
}

// Função para mostrar o resultado final
void exibirResultado(String nome, int acertos, int total) {
  print('\n===== RESULTADO FINAL =====');
  print('Jogador: $nome');
  print('Você acertou $acertos de $total perguntas.');

  if (acertos == total) {
    print('Excelente! Você acertou todas!');
  } else if (acertos >= (total * 0.6).ceil()) {
    print('Muito bem! Você teve um bom desempenho!');
  } else {
    print('Continue estudando e tente novamente!');
  }
}

void main() {
  print('===== QUIZ DE CONHECIMENTOS GERAIS =====');

  // Lista de perguntas e respostas
  List<Map<String, dynamic>> perguntas = [
    {
      'pergunta': 'Qual é o maior planeta do Sistema Solar?',
      'opcoes': ['A) Terra', 'B) Marte', 'C) Júpiter', 'D) Vênus'],
      'resposta': 'C',
    },
    {
      'pergunta': 'Qual é a capital do Brasil?',
      'opcoes': ['A) São Paulo', 'B) Brasília', 'C) Rio de Janeiro', 'D) Salvador'],
      'resposta': 'B',
    },
    {
      'pergunta': 'Quantos continentes existem tradicionalmente?',
      'opcoes': ['A) 3', 'B) 5', 'C) 6', 'D) 7'],
      'resposta': 'D',
    },
    {
      'pergunta': 'Qual destes animais é um mamífero?',
      'opcoes': ['A) Golfinho', 'B) Tartaruga', 'C) Galinha', 'D) Sapo'],
      'resposta': 'A',
    },
    {
      'pergunta': 'Quanto é 8 x 7?',
      'opcoes': ['A) 54', 'B) 56', 'C) 64', 'D) 48'],
      'resposta': 'B',
    },
  ];

  String nome = solicitarNome();
  print('\nOlá, $nome! Vamos começar!\n');

  int acertos = 0;

  // Percorre a lista de perguntas
  for (int i = 0; i < perguntas.length; i++) {
    exibirPergunta(perguntas[i], i + 1);

    String resposta = solicitarResposta();
    String correta = perguntas[i]['resposta'];

    if (verificarResposta(resposta, correta)) {
      print('Parabéns! Você acertou!');
      acertos++;
    } else {
      List<String> opcoes = List<String>.from(perguntas[i]['opcoes']);

      String alternativaCorreta = opcoes.firstWhere(
        (opcao) => opcao.startsWith('$correta)'),
      );

      print('Você errou! A resposta correta era $alternativaCorreta.');
    }
  }

  exibirResultado(nome, acertos, perguntas.length);
}

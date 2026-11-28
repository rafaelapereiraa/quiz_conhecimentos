
import 'dart:io';

void main() {
  print('===== QUIZ DE CONHECIMENTOS GERAIS =====');

  // Solicita o nome do jogador
  stdout.write('Digite seu nome: ');
  String nome = stdin.readLineSync() ?? '';

  while (nome.trim().isEmpty) {
    print('O nome não pode ficar vazio!');
    stdout.write('Digite seu nome: ');
    nome = stdin.readLineSync() ?? '';
  }

  print('\nOlá, $nome! Vamos começar!\n');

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

  int acertos = 0;

  // Percorre todas as perguntas
  for (int i = 0; i < perguntas.length; i++) {
    print('\nPergunta ${i + 1}: ${perguntas[i]['pergunta']}');

    for (String opcao in perguntas[i]['opcoes']) {
      print(opcao);
    }

    stdout.write('Sua resposta (A, B, C ou D): ');
    String resposta = stdin.readLineSync()?.trim().toUpperCase() ?? '';

    while (!['A', 'B', 'C', 'D'].contains(resposta)) {
      print('Resposta inválida! Digite A, B, C ou D.');
      stdout.write('Sua resposta: ');
      resposta = stdin.readLineSync()?.trim().toUpperCase() ?? '';
    }

    if (resposta == perguntas[i]['resposta']) {
      print('Parabéns! Você acertou!');
      acertos++;
    } else {
      print('Você errou! A resposta correta era ${perguntas[i]['resposta']}.');
    }
  }

  // Resultado final
  print('\n===== RESULTADO FINAL =====');
  print('Jogador: $nome');
  print('Você acertou $acertos de ${perguntas.length} perguntas.');

  if (acertos == 5) {
    print('Excelente! Você acertou todas!');
  } else if (acertos >= 3) {
    print('Muito bem! Você teve um bom desempenho!');
  } else {
    print('Continue estudando e tente novamente!');
  }
}

import 'dart:io';

void main() {
  print('======================================');
  print('      QUIZ MARANHÃO: TU SABES MESMO?');
  print('======================================');

  print('');
  print('Bora descobrir se tu conheces mesmo o Maranhão?');
  print('');

  stdout.write('Como tu te chamas? ');
  String? nomeDigitado = stdin.readLineSync();

  String nome;

  if (nomeDigitado == null || nomeDigitado.trim().isEmpty) {
    nome = 'Maranhense misterioso';
  } else {
    nome = nomeDigitado.trim();
  }

  print('');
  print('Eita, $nome! Preparado para o desafio?');
  print('Nosso quiz já vai começar!');

  List<Map<String, dynamic>> perguntas = [
    {
      'pergunta': 'Qual é a capital do Maranhão?',
      'alternativas': [
        'A) Imperatriz',
        'B) São Luís',
        'C) Caxias',
        'D) Bacabal',
      ],
      'correta': 'B',
    },
    {
      'pergunta': 'Qual é a cor tradicional do Guaraná Jesus?',
      'alternativas': [
        'A) Verde',
        'B) Amarelo',
        'C) Rosa',
        'D) Azul',
      ],
      'correta': 'C',
    },
    {
      'pergunta': 'O Parque Nacional dos Lençóis Maranhenses é famoso por suas:',
      'alternativas': [
        'A) Montanhas nevadas',
        'B) Dunas e lagoas',
        'C) Cachoeiras gigantes',
        'D) Florestas de pinheiros',
      ],
      'correta': 'B',
    },
    {
      'pergunta': 'Qual manifestação cultural maranhense tem como símbolo principal um boi?',
      'alternativas': [
        'A) Bumba-meu-boi',
        'B) Frevo',
        'C) Congada',
        'D) Maracatu',
      ],
      'correta': 'A',
    },
    {
      'pergunta': 'Qual palmeira típica do Maranhão tem frutos utilizados na produção de óleo, sabão e outros produtos?',
      'alternativas': [
        'A) Cupuaçu',
        'B) Juçara',
        'C) Babaçu',
        'D) Coco',
      ],
      'correta': 'C',
    },
    {
      'pergunta': 'Qual cidade maranhense é conhecida como a Princesa do Sertão?',
      'alternativas': [
        'A) Balsas',
        'B) Caxias',
        'C) Barreirinhas',
        'D) Pinheiro',
      ],
      'correta': 'B',
    },
    {
      'pergunta': 'Qual destes pratos é bastante tradicional na culinária maranhense?',
      'alternativas': [
        'A) Arroz de cuxá',
        'B) Feijoada carioca',
        'C) Barreado',
        'D) Acarajé',
      ],
      'correta': 'A',
    },
    {
      'pergunta': 'Qual estilo musical tem uma forte relação com a cultura de São Luís?',
      'alternativas': [
        'A) Sertanejo',
        'B) Reggae',
        'C) Rock',
        'D) Funk',
      ],
      'correta': 'B',
    },
    {
      'pergunta': 'Qual é o apelido carinhoso dado à cidade de São Luís?',
      'alternativas': [
        'A) Cidade Maravilhosa',
        'B) Terra da Garoa',
        'C) Ilha do Amor',
        'D) Cidade Sorriso',
      ],
      'correta': 'C',
    },
    {
      'pergunta': 'Qual material é muito associado aos tradicionais azulejos dos casarões do Centro Histórico de São Luís?',
      'alternativas': [
        'A) Cerâmica',
        'B) Madeira',
        'C) Palha',
        'D) Vidro',
      ],
      'correta': 'A',
    },
  ];

  int pontos = 0;

  for (int i = 0; i < perguntas.length; i++) {
    print('');
    print('======================================');
    print('Pergunta ${i + 1} de ${perguntas.length}');
    print(perguntas[i]['pergunta']);

    for (String alternativa in perguntas[i]['alternativas']) {
      print(alternativa);
    }

    String resposta = lerResposta();

    if (resposta == perguntas[i]['correta']) {
      print('Eita! Acertou! Muito bem!');
      pontos++;
    } else {
      print('Não foi dessa vez! A resposta correta era ${perguntas[i]['correta']}.');
    }
  }

  mostrarResultado(nome, pontos, perguntas.length);
}

// FUNÇÃO 1: recebe e valida a resposta do jogador.
String lerResposta() {
  stdout.write('Digite sua resposta (A, B, C ou D): ');
  String resposta = stdin.readLineSync()?.trim().toUpperCase() ?? '';

  while (!['A', 'B', 'C', 'D'].contains(resposta)) {
    print('Resposta inválida! Digite A, B, C ou D.');
    stdout.write('Sua resposta: ');
    resposta = stdin.readLineSync()?.trim().toUpperCase() ?? '';
  }

  return resposta;
}

// FUNÇÃO 2: apresenta o resultado final do jogador.
void mostrarResultado(String nome, int pontos, int total) {
  print('');
  print('======================================');
  print('FIM DO QUIZ!');
  print('Jogador: $nome');
  print('Você acertou $pontos de $total perguntas!');

  if (pontos >= 8) {
    print('Eita, tu conheces muito do Maranhão!');
  } else if (pontos >= 5) {
    print('Muito bem! Tu conheces um bocado do Maranhão!');
  } else {
    print('Oxente! Precisas conhecer mais o nosso Maranhão!');
  }

  print('======================================');
}

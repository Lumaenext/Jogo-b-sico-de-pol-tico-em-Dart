import 'dart:math';
import 'dart:io';
import 'dart:async';

//Feito por: Lucas Martin
//Atualização: 10/12/26
//Horas trabalhadas: 7
//Codigo ainda precisa de atualizações

void main() async {
  Random rand = Random();
  
  //Variveis iniciais
  int populacao = rand.nextInt(2000) + 1000;
  int dinheiro = rand.nextInt(6000) + 2000;
  int aprovacao = 60;
  int aprovacaoInternacional = 60;
  int ano = 0;
  int mes = 0;

  String nomeAdm = "";
  String nome = "";
  String nomePais = "";

  // Cadastro
  if (nomeAdm.isEmpty || nome.isEmpty || nomePais.isEmpty) {
    print("Seu nome:");
    nome = stdin.readLineSync() ?? "";

    print("Nome do seu vice:");
    nomeAdm = stdin.readLineSync() ?? "";

    print("Nome da nação:");
    nomePais = stdin.readLineSync() ?? "";

    print("\n--- $nomePais ---");
    print("Tempo de mandato: ANO $ano | MÊS $mes");
    print("Presidente: $nome");
    print("Vice: $nomeAdm");
  }

  //Menu principal
  while (true) {
    int num = rand.nextInt(100);

    await Future.delayed(Duration(seconds: 3));

    if (dinheiro >= populacao && aprovacao >= 20 && populacao >= 900) {
      populacao += rand.nextInt(3000) - rand.nextInt(1000);
      dinheiro += rand.nextInt(populacao) + 50; 
    } else {
      //AREA IMPEACHMENT
      populacao += rand.nextInt(2000) - rand.nextInt(1000);
      dinheiro += rand.nextInt(populacao) - 50;

      await Future.delayed(Duration(seconds: 1));

      print(
        "\n$nomeAdm: Deputados e Senadores estão planejando um possivel processo de impeachment!",
      );

      await Future.delayed(Duration(seconds: 3));

      if (rand.nextInt(aprovacao) <= 7) {
        print("\n$nomeAdm: Foi aberto um processo de impeachment");

        await Future.delayed(Duration(seconds: 1));

        bool vot = votacaoImpe(aprovacao);

        if (vot == true) {

          await Future.delayed(Duration(seconds: 1));
          print("\n--- Relatório ---");
          print("\n--- $nomePais ---");
          print("Tempo de mandato: ANO $ano | MÊS $mes");

          await Future.delayed(Duration(seconds: 1));

          print("Você tomou impeachment, FIM DE MANDATO");
          break;
        }
      }
    }

    //Sorteio
    if (num % 2 == 0) {
      List<int> resultado = decisao(nomeAdm, dinheiro);
      dinheiro -= resultado[0];
      aprovacao += resultado[1];
    } else {
      List<int> resultadoImportante = decisaoImportante(nomeAdm, dinheiro);
      aprovacao += resultadoImportante[0];
      aprovacaoInternacional += resultadoImportante[1];
      dinheiro -= resultadoImportante[2];
    }

    if(aprovacao >= 100){
      aprovacao = 100;
    }

    if(aprovacaoInternacional >= 100){
      aprovacaoInternacional = 100;
    }

    if(aprovacao <= 0){
      aprovacao = 0;
    }

    if(aprovacaoInternacional <= 0){
      aprovacaoInternacional = 0;
    }

    if(populacao <= 0){
      populacao = 0;
    }
    
    //Relatorio para o usuario
    print("\n--- Relatório ---");
    print("Tempo de mandato: ANO $ano | MÊS $mes");
    print("População: $populacao");
    print("Dinheiro: $dinheiro");
    print("Aprovação: $aprovacao%");
    print("Aprovação Internacional: $aprovacaoInternacional%");
    mes++;
    if (mes >= 12) {
      mes = 0;
      ano++;
    }

    //Anotações:
    //Adicionar posteriormente sistema de votação
    //Adicionar sistema de tomada de posse
    //Sistema para diminuir aprovação
    
  }
}

//Votação para o IMPEACHMENT
bool votacaoImpe(int aprov) {
  Random rand = Random();

  int camara = rand.nextInt(513);
  int senado = rand.nextInt(81);

  if (camara >= (242 + aprov)) {
    print("CAMARA APROVA impeachment!");
    if (senado >= (34 + aprov)) {
      print("SENADO APROVA impeachment!");
      return true;
    } else {
      print("SENADO NÃO APROVA impeachment");
      return false;
    }
  } else {
    print("CAMARA NÃO APROVA IMPECTHEM");
    return false;
  }
}

//Area das decisões comuns
List<int> decisao(String nome, int dinheiro) {
  Random rand = Random();

  List<String> decisoes = [
    "Uma rua está esburacada, você a pavimenta?",
    "Uma empresa não está gerando lucro, deseja privatizar?",
    "Um setor está pedindo aumento de verba, deseja aumentar?",
    "Um reporter faz uma pergunta polemica, você deseja responder?",
    "A população exige maior transparência nos gastos governamentais.",
    "Professores ameaçam entrar em greve por melhores salários. Você negocia?",
  ];
  // Escolhe um evento aleatório
  int indice = rand.nextInt(decisoes.length);

  int valorCusto;

  while (true){
    valorCusto = (rand.nextInt(8000) + rand.nextInt(1500) + (dinheiro) ~/ 2) - rand.nextInt(1000);

    if(valorCusto >= 2600){
      break;
    }
  }

  int alteracao = rand.nextInt(11) + 6;

  print(
    "\n$nome: ${decisoes[indice]}\n"
    "Custo: $valorCusto\n"
    "Aprovação: $alteracao\n"
    "S ou N?",
  );

  String resposta = (stdin.readLineSync() ?? "").toUpperCase();

  switch (resposta) {
    case "S":
      if (dinheiro >= valorCusto) {
        print("Decisão aprovada!");
        return [valorCusto, alteracao];
      } else {
        print("Dinheiro insuficiente!");
        return [0, 0];
      }

    case "N":
      print("Decisão recusada!");
      return [0, -alteracao];

    default:
      print("Resposta inválida!");
      return [0, -alteracao];
  }
}

//Area das decisões que irão afetar ambas as aprovações
List<int> decisaoImportante(String nome, int dinheiro) {
  Random rand = Random();
  List<String> decisaoesImportantes = [
    "Alguém no Brasil esta sendo investigado por corrupção, deseja investigar?",
    "Alguns imigrantes vieram para cá, deseja tomar alguma atitude?",
    "A ONU solicita ajuda humanitária para uma região em crise.",
  ];

  // Escolhe um evento aleatório
  int indice = rand.nextInt(decisaoesImportantes.length);

  int custo;

  while (true){
    custo = (rand.nextInt(8000) + (rand.nextInt(3500) + 1000)) - rand.nextInt(1000);

    if(custo >= 4600){
      break;
    }
  }
  int alteracao = rand.nextInt(11) + 9;

  int alteracaoInter = rand.nextInt(11) + 7;

  print(
    "\n$nome: ${decisaoesImportantes[indice]}\n"
    "Aprovação: $alteracao\n"
    "Ação Internacional: $alteracaoInter\n"
    "Custo para operação: $custo\n"
    "S ou N?",
  );

  String resposta = (stdin.readLineSync() ?? "").toUpperCase();

  switch (resposta) {
    case "S":
    if(dinheiro >= custo){
      print("Ação tomada!");
      return [alteracao, alteracaoInter, custo];
    }else{
      print("Ação recusada, falta de verba!");
      return [-alteracao, -alteracaoInter, 0];
    }
    case "N":
      print("Ação recusada!");
      return [-alteracao, -alteracaoInter, 0];

    default:
      print("Resposta inválida!");
      return [-alteracao, -alteracaoInter, 0];
  }
}

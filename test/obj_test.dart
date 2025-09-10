import 'package:flutter_test/flutter_test.dart';



abstract class Pessoa {
  late int _id;
  String nome;

  Pessoa(this.nome);

  int get id => _id;

  set id(int id) {
    if (id > 0) {
      _id = id;
    } else {
      throw ArgumentError('Identificador deve ser positivo.');
    }
  }
}

mixin Ano {
  late int _ano;

  int get ano => _ano;

  set ano(int ano) {
    if (ano > 0) {
      _ano = ano;
    } else {
      throw ArgumentError('Ano deve ser positivo.');
    }
  }
}

class Aluno extends Pessoa with Ano {
  Aluno(super.nome, int ano) {
    this.ano = ano;
  }
}

class Professor extends Pessoa {
  String especialidade;

  Professor(super.nome, this.especialidade);
}

class Disciplina {
  String nome;
  Disciplina(this.nome);
}

class Turma with Ano {
  Disciplina disciplina;
  Professor professor;
  final List<Aluno> _alunos = [];

  Turma(this.disciplina, this.professor, int ano) {
    this.ano = ano;
  }

  void matricular(Aluno aluno) {
    if (aluno.ano == ano) {
      _alunos.add(aluno);
    } else {
      throw ArgumentError('Ano do aluno deve coincidir com o da turma.');
    }
  }

  List<Aluno> get alunos => List.unmodifiable(_alunos);
}

class Historico extends Turma {
  Map<Aluno, List<double>> notas = {};

  Historico(super.disciplina, super.professor, super.ano);

  @override
  void matricular(Aluno aluno) {
    super.matricular(aluno);
    notas[aluno] = [];
  }

  double media(Aluno aluno) {
    if (notas[aluno] == null || notas[aluno]!.isEmpty) {
      return 0.0;
    }
    return notas[aluno]!.reduce((a, b) => a + b) / notas[aluno]!.length;
  }

  bool isAprovado(Aluno aluno) {
    return media(aluno) >= 6.0; // aprovado com média >= 6
  }
}


void main() {
  test('Testar matrícula de alunos e validações de erro', () {
    Disciplina disciplina1 = Disciplina('Flutter');
    Professor professor1 = Professor('Carlos', 'Desenvolvimento Mobile');
    professor1.id = 10;

    Historico historico1 = Historico(disciplina1, professor1, 2023);

    // Cadastrar primeiro aluno sem erros
    Aluno aluno1 = Aluno('Maria', 2023);
    aluno1.id = 1;
    historico1.matricular(aluno1);
    expect(historico1.media(aluno1), 0.0);

    // Cadastrar segundo aluno com erros
    Aluno aluno2 = Aluno('Paula', 2022);

    // Testar ID inválido
    try {
      aluno2.id = 0;
    } catch (error) {
      expect(error, isA<ArgumentError>());
    }

    // Testar matrícula com ano diferente
    try {
      historico1.matricular(aluno2);
    } catch (error) {
      expect(error, isA<ArgumentError>());
    }

    // Validar professor da turma
    expect(historico1.professor.nome, 'Carlos');
    expect(historico1.professor.especialidade, 'Desenvolvimento Mobile');
  });

  test('Verificar aprovação e reprovação de alunos', () {
    Disciplina disciplina1 = Disciplina('Flutter');
    Professor professor1 = Professor('Ana', 'Programação Orientada a Objetos');
    Historico historico1 = Historico(disciplina1, professor1, 2023);

    // Aluno aprovado
    Aluno aluno1 = Aluno('João', 2023);
    aluno1.id = 2;
    historico1.matricular(aluno1);
    historico1.notas[aluno1] = [8.0, 7.0, 9.0];
    expect(historico1.media(aluno1), 8.0);
    expect(historico1.isAprovado(aluno1), true);

    // Aluno reprovado
    Aluno aluno2 = Aluno('Clara', 2023);
    aluno2.id = 3;
    historico1.matricular(aluno2);
    historico1.notas[aluno2] = [5.0, 4.0, 6.0];
    expect(historico1.media(aluno2), 5.0);
    expect(historico1.isAprovado(aluno2), false);
  });

  test('Aluno sem notas deve ter média 0.0 e reprovação', () {
    Disciplina disciplina1 = Disciplina('Flutter');
    Professor professor1 = Professor('Lucas', 'Banco de Dados');
    Historico historico1 = Historico(disciplina1, professor1, 2023);

    Aluno aluno1 = Aluno('Fernanda', 2023);
    aluno1.id = 4;
    historico1.matricular(aluno1);

    expect(historico1.media(aluno1), 0.0);
    expect(historico1.isAprovado(aluno1), false);
  });
}

import 'package:flutter_test/flutter_test.dart';

Map<String, List<double>> alunos = {};

void main() {
  setUp(() {
    alunos = {
      'Maria': [8.0, 9.0],
      'Bruna': [7.0, 7.0],
      'Carla': [10.0, 9.0],
    };
  });

  test('Adicionar elemento', () {
    alunos.putIfAbsent('Elena', () => [9.0, 8.0]);
    expect(alunos.containsKey('Elena'), isTrue);
    expect(alunos['Elena'], equals([9.0, 8.0]));
  });

  test('Adicionar outro dicionário', () {
    alunos.addAll({
      'Elena': [9.0, 8.0],
      'Luiza': [8.0, 9.0],
    });
    expect(alunos.containsKey('Elena'), isTrue);
    expect(alunos.containsKey('Luiza'), isTrue);
  });

  test('Remover elemento', () {
    alunos.remove('Bruna');
    expect(alunos.containsKey('Bruna'), isFalse);
  });

  test('Atualizar elemento', () {
    alunos.update('Carla', (value) => [9.0, 8.0]);
    expect(alunos['Carla'], equals([9.0, 8.0]));
    alunos['Carla'] = [8.0, 9.0];
    expect(alunos['Carla'], equals([8.0, 9.0]));
  });

  test('Testar percorrer dicionário', () {
    alunos.addAll({
      'Elena': [9.0, 8.0],
      'Luiza': [8.0, 9.0],
    });

    expect(alunos.keys, containsAll(['Maria', 'Carla', 'Bruna', 'Elena', 'Luiza']));
    expect(alunos.values, containsAll([
      [8.0, 9.0],
      [10.0, 9.0],
      [7.0, 7.0],
      [9.0, 8.0],
      [8.0, 9.0],
    ]));

    double soma = 0;
    alunos.forEach((key, value) {
      for (double nota in value) {
        soma += nota;
      }
    });
    expect(soma, greaterThan(0));
  });

  test('Calcular médias', () {
    alunos.addAll({
      'Elena': [9.0, 8.0],
      'Luiza': [8.0, 9.0],
    });

    Map<String, double> medias = {};
    alunos.forEach((key, value) {
      double soma = value.fold(0, (a, b) => a + b);
      medias[key] = value.isNotEmpty ? soma / value.length : 0;
    });

    expect(medias['Maria'], 8.5);
    expect(medias['Carla'], 9.5);
    expect(medias['Elena'], 8.5);
    expect(medias['Luiza'], 8.5);
  });
}

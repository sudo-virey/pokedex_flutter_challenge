import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_flutter_challenge/data/datasources/pokemon_remote_data_source.dart';
import 'package:pokedex_flutter_challenge/data/models/pokemon_model.dart';
import 'package:pokedex_flutter_challenge/data/repositories/pokemon_repository_impl.dart';

class MockPokemonRemoteDataSource extends Mock implements PokemonRemoteDataSource {}

void main() {
  late PokemonRepositoryImpl repository;
  late MockPokemonRemoteDataSource mockDataSource;

  setUp(() {
    mockDataSource = MockPokemonRemoteDataSource();
    repository = PokemonRepositoryImpl(remoteDataSource: mockDataSource);
  });

  group('PokemonRepository', () {
    // trae los datos mockeados
    test('retorna lista si el datasource responde ok', () async {
      final models = [const PokemonModel(id: 1, name: 'bulbasaur', imageUrl: '')];

      when(() => mockDataSource.getPokemonList(any(), any()))
          .thenAnswer((_) async => models);

      final result = await repository.getPokemonList(offset: 0, limit: 20);
      expect(result, equals(models));
    });

    // lanza error de red
    test('lanza excepcion si falla', () async {
      when(() => mockDataSource.getPokemonList(any(), any()))
          .thenThrow(Exception('Error 500'));

      expect(
        () => repository.getPokemonList(offset: 0, limit: 20),
        throwsException,
      );
    });

    test('obtiene detalle por id', () async {
      const model = PokemonModel(id: 1, name: 'bulba', imageUrl: '');
      when(() => mockDataSource.getPokemonDetail(any()))
          .thenAnswer((_) async => model);

      final result = await repository.getPokemonDetail(id: 1);
      expect(result.id, 1);
    });
  });
}
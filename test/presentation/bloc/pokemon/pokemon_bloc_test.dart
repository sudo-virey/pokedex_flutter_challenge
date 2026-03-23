import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_flutter_challenge/domain/entities/pokemon_entity.dart';
import 'package:pokedex_flutter_challenge/domain/repositories/pokemon_repository.dart';
import 'package:pokedex_flutter_challenge/presentation/bloc/pokemon/pokemon_bloc.dart';
import 'package:pokedex_flutter_challenge/presentation/bloc/pokemon/pokemon_event.dart';
import 'package:pokedex_flutter_challenge/presentation/bloc/pokemon/pokemon_state.dart';

class MockPokemonRepository extends Mock implements PokemonRepository {}

void main() {
  late PokemonBloc bloc;
  late MockPokemonRepository mockRepo;

  setUp(() {
    mockRepo = MockPokemonRepository();
    bloc = PokemonBloc(repository: mockRepo);
  });

  const dummyList = [
    PokemonEntity(id: 1, name: 'bulbasaur', imageUrl: ''),
    PokemonEntity(id: 2, name: 'ivysaur', imageUrl: ''),
  ];

  group('PokemonBloc', () {
    test('estado inicial', () {
      expect(bloc.state, isA<PokemonInitial>());
    });

    // emite loading y luego loaded
    blocTest<PokemonBloc, PokemonState>(
      'fetch exitoso',
      setUp: () {
        when(() => mockRepo.getPokemonList(offset: any(named: 'offset'), limit: any(named: 'limit')))
            .thenAnswer((_) async => dummyList);
      },
      build: () => bloc,
      act: (b) => b.add(const FetchPokemonList()),
      expect: () => [
        isA<PokemonLoading>(),
        isA<PokemonLoaded>().having((s) => s.pokemonList.length, 'lenght', 2),
      ],
    );

    // filtra la lista actual
    blocTest<PokemonBloc, PokemonState>(
      'busca por nombre',
      build: () => bloc,
      seed: () => const PokemonLoaded(
        allPokemon: dummyList,
        pokemonList: dummyList,
        sortBy: 'id',
      ),
      act: (b) => b.add(const SearchPokemonEvent('ivy')),
      expect: () => [
        isA<PokemonLoaded>().having((s) => s.pokemonList.first.name, 'name', 'ivysaur'),
      ],
    );
  });
}
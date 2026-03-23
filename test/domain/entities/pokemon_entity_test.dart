import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_flutter_challenge/domain/entities/pokemon_entity.dart';

void main() {
  group('PokemonEntity', () {
    test('valida igualdad con equatable', () {
      const p1 = PokemonEntity(id: 1, name: 'Bulba', imageUrl: 'url');
      const p2 = PokemonEntity(id: 1, name: 'Bulba', imageUrl: 'url');

      expect(p1, equals(p2));
    });

    test('diferentes id no son iguales', () {
      const p1 = PokemonEntity(id: 1, name: 'Bulba', imageUrl: 'url');
      const p2 = PokemonEntity(id: 2, name: 'Ivysaur', imageUrl: 'url2');

      expect(p1, isNot(equals(p2)));
    });

    // verifica nulos en campos opcionales
    test('soporta campos nulos sin tronar', () {
      const p = PokemonEntity(
        id: 1,
        name: 'Bulba',
        imageUrl: 'url',
        types: null,
      );
      expect(p.types, isNull);
    });

    test('lista vacia es diferente a null', () {
      const p1 = PokemonEntity(
        id: 1,
        name: 'Bulba',
        imageUrl: 'url',
        moves: [],
      );
      const p2 = PokemonEntity(
        id: 1,
        name: 'Bulba',
        imageUrl: 'url',
        moves: null,
      );

      expect(p1, isNot(equals(p2)));
    });

    test('es inmutable (const)', () {
      const pokemon = PokemonEntity(
        id: 1,
        name: 'Bulbasaur',
        imageUrl: 'https://example.com/bulbasaur.png',
      );

      expect(pokemon.name, 'Bulbasaur');
    });
  });
}




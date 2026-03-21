
import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_flutter_challenge/domain/entities/pokemon_entity.dart';
void main() {
  test('PokemonEntity should support value equality', () {
    const pokemon1 = PokemonEntity(id: 1, name: 'Bulbasaur', imageUrl: 'url');
    const pokemon2 = PokemonEntity(id: 1, name: 'Bulbasaur', imageUrl: 'url');

    expect(pokemon1, equals(pokemon2));
  });
}
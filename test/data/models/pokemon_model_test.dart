import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_flutter_challenge/data/models/pokemon_model.dart';

void main() {
  group('PokemonModel.fromJson', () {
    
    // mapeo basico de la lista
    test('parsea json del endpoint de lista', () {
      final json = {
        'name': 'bulbasaur',
        'url': 'https://pokeapi.co/api/v2/pokemon/1/',
      };

      final model = PokemonModel.fromJson(json);
      expect(model.id, 1);
      expect(model.name, 'bulbasaur');
    });

    // detalle completo
    test('obtiene valores del json de detalle', () {
      final json = {
        'id': 1,
        'name': 'bulbasaur',
        'weight': 69,
        'types': [
          {'type': {'name': 'grass'}}
        ],
        'sprites': {}
      };

      final model = PokemonModel.fromJson(json);
      expect(model.id, 1);
      expect(model.types, contains('grass'));
      expect(model.weight, 69);
    });

    // TODO: ver si falta mapear mas moves luego
    test('limita los movimientos a 2', () {
      final json = {
        'id': 1,
        'name': 'bulbasaur',
        'moves': [
          {'move': {'name': 'm1'}},
          {'move': {'name': 'm2'}},
          {'move': {'name': 'm3'}},
        ],
        'sprites': {},
      };

      final model = PokemonModel.fromJson(json);
      expect(model.moves!.length, 2);
    });
  });
}
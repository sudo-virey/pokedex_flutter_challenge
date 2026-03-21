import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokedex_flutter_challenge/domain/entities/pokemon_entity.dart';
import 'pokemon_event.dart';
import 'pokemon_state.dart';
import '../../../domain/repositories/pokemon_repository.dart';

class PokemonBloc extends Bloc<PokemonEvent, PokemonState> {
  final PokemonRepository repository;

  PokemonBloc({required this.repository}) : super(PokemonInitial()) {
    
    // Carga inicial de Pokémon
    on<FetchPokemonList>((event, emit) async {
      emit(PokemonLoading());
      try {
        final list = await repository.getPokemonList(
          offset: event.offset,
          limit: event.limit,
        );
        // Se asigna la misma lista en ambas variables al inicio
        emit(PokemonLoaded(allPokemon: list, pokemonList: list, sortBy: 'id'));
      } catch (e) {
        emit(const PokemonError(message: "No se logró cargar la información"));
      }
    });

    // (Filtrado en memoria)
    on<SearchPokemonEvent>((event, emit) {
      if (state is PokemonLoaded) {
        final currentState = state as PokemonLoaded;
        final query = event.query.toLowerCase();

        // Siempre filtra basado en allPokemon
        final filteredList = currentState.allPokemon.where((pokemon) {
          return pokemon.name.toLowerCase().contains(query);
        }).toList();

        // SEMANTIENE EL ORDEN: Si ya estaba ordenado por nombre, se aplica a la búsqueda
        _applySort(filteredList, currentState.sortBy);

        emit(PokemonLoaded(
          allPokemon: currentState.allPokemon,
          pokemonList: filteredList,
          sortBy: currentState.sortBy,
        ));
      }
    });

    // (Ordenamiento en memoria)
    on<SortPokemonEvent>((event, emit) {
      if (state is PokemonLoaded) {
        final currentState = state as PokemonLoaded;
        
        //se copia la lista que se está viendo actualmente (ya sea filtrada o no)
        final listToSort = List<PokemonEntity>.from(currentState.pokemonList);

        _applySort(listToSort, event.sortBy);

        emit(PokemonLoaded(
          allPokemon: currentState.allPokemon, // Mantenemos la original intacta
          pokemonList: listToSort,            // se emite la lista actual ordenada
          sortBy: event.sortBy,
        ));
      }
    });
  }

  // Método auxiliar para evitar repetir la lógica de ordenación (DRY)
  void _applySort(List<PokemonEntity> list, String sortBy) {
    if (sortBy == 'id') {
      list.sort((a, b) => a.id.compareTo(b.id));
    } else {
      list.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    }
  }
}
import 'package:flutter_bloc/flutter_bloc.dart';
import 'pokemon_event.dart';
import 'pokemon_state.dart';
import '../../../domain/repositories/pokemon_repository.dart';

class PokemonBloc extends Bloc<PokemonEvent, PokemonState> {
  final PokemonRepository repository;

  PokemonBloc({required this.repository}) : super(PokemonInitial()) {
    on<FetchPokemonList>((event, emit) async {
      emit(PokemonLoading());
      try {
        // se usan los valores que vienen del evento
        final list = await repository.getPokemonList(
          offset: event.offset, 
          limit: event.limit,
        );
        emit(PokemonLoaded(pokemonList: list));
      } catch (e) {
        emit(const PokemonError(message: "No se logró cargar la información"));
      }
    });
  }
}
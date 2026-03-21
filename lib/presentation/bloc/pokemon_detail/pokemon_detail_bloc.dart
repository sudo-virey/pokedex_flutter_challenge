import 'package:flutter_bloc/flutter_bloc.dart';
import 'pokemon_detail_event.dart';
import 'pokemon_detail_state.dart';
import '../../../domain/repositories/pokemon_repository.dart';

class PokemonDetailBloc extends Bloc<PokemonDetailEvent, PokemonDetailState> {
  final PokemonRepository repository;

  PokemonDetailBloc({required this.repository}) : super(PokemonDetailInitial()) {
    
    // obtener el detalle de un pokemon por ID
    on<GetPokemonDetailEvent>((event, emit) async {
      emit(PokemonDetailLoading());
      try {
        final pokemon = await repository.getPokemonDetail(id: event.id);
        emit(PokemonDetailLoaded(pokemon: pokemon));
      } catch (e) {
        emit(const PokemonDetailError(message: "Failed to load pokemon detail"));
      }
    });
  }
}
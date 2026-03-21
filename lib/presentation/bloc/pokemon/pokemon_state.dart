import 'package:equatable/equatable.dart';
import '../../../domain/entities/pokemon_entity.dart';

abstract class PokemonState extends Equatable {
  const PokemonState();
  @override
  List<Object> get props => [];
}

class PokemonInitial extends PokemonState {}
class PokemonLoading extends PokemonState {}

class PokemonLoaded extends PokemonState {
  final List<PokemonEntity> allPokemon; // La lista completa original
  final List<PokemonEntity> pokemonList; // La lista que se muestra (filtrada/ordenada)
  final String sortBy;
  
  const PokemonLoaded({
    required this.allPokemon, 
    required this.pokemonList, 
    this.sortBy = 'id',
  });

  @override
  List<Object> get props => [allPokemon, pokemonList, sortBy];
}

class PokemonError extends PokemonState {
  final String message;
  const PokemonError({required this.message});

  @override
  List<Object> get props => [message];
}
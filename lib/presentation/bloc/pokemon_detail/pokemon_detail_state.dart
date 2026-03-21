import 'package:equatable/equatable.dart';
import '../../../domain/entities/pokemon_entity.dart';

abstract class PokemonDetailState extends Equatable {
  const PokemonDetailState();
  @override
  List<Object> get props => [];
}

class PokemonDetailInitial extends PokemonDetailState {}

class PokemonDetailLoading extends PokemonDetailState {}

class PokemonDetailLoaded extends PokemonDetailState {
  final PokemonEntity pokemon; // Aqui viene el pokemon ya con stats, moves, etc.

  const PokemonDetailLoaded({required this.pokemon});

  @override
  List<Object> get props => [pokemon];
}

class PokemonDetailError extends PokemonDetailState {
  final String message;
  const PokemonDetailError({required this.message});

  @override
  List<Object> get props => [message];
}
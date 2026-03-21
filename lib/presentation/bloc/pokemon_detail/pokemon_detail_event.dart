import 'package:equatable/equatable.dart';

abstract class PokemonDetailEvent extends Equatable {
  const PokemonDetailEvent();
  @override
  List<Object> get props => [];
}

// evento para solicitar la informacion extra del pokemon
class GetPokemonDetailEvent extends PokemonDetailEvent {
  final int id;
  
  const GetPokemonDetailEvent(this.id);

  @override
  List<Object> get props => [id];
}
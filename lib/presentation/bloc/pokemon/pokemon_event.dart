import 'package:equatable/equatable.dart';

abstract class PokemonEvent extends Equatable {
  const PokemonEvent();
  @override
  List<Object> get props => [];
}

class FetchPokemonList extends PokemonEvent {
  final int offset;
  final int limit;
  const FetchPokemonList({this.offset = 0, this.limit = 2000});
  
  @override
  List<Object> get props => [offset, limit];
}

class SortPokemonEvent extends PokemonEvent {
  final String sortBy; // 'id' o 'name' 
  const SortPokemonEvent(this.sortBy);
}

class SearchPokemonEvent extends PokemonEvent {
  final String query;
  const SearchPokemonEvent(this.query);

  @override
  List<Object> get props => [query];
}
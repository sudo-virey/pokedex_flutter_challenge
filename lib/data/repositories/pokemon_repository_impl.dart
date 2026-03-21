import '../../domain/entities/pokemon_entity.dart';
import '../../domain/repositories/pokemon_repository.dart';
import '../datasources/pokemon_remote_data_source.dart';

class PokemonRepositoryImpl implements PokemonRepository {
  final PokemonRemoteDataSource remoteDataSource;

  PokemonRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<PokemonEntity>> getPokemonList({required int offset, required int limit}) async {
    return remoteDataSource.getPokemonList(offset, limit);
  }

  @override
  Future<PokemonEntity> getPokemonDetail({required int id}) async {
    return remoteDataSource.getPokemonDetail(id);
  }

  
}
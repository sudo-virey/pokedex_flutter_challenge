import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'data/datasources/pokemon_remote_data_source.dart';
import 'data/repositories/pokemon_repository_impl.dart';
import 'domain/repositories/pokemon_repository.dart';
import 'presentation/bloc/pokemon/pokemon_bloc.dart';

final sl = GetIt.instance; // sl = Service Locator

Future<void> init() async {
  
  sl.registerFactory(() => PokemonBloc(repository: sl()));

  sl.registerLazySingleton<PokemonRepository>(() => PokemonRepositoryImpl(remoteDataSource: sl()));

  sl.registerLazySingleton<PokemonRemoteDataSource>(() => PokemonRemoteDataSourceImpl(client: sl()));

  sl.registerLazySingleton(() => http.Client());
}
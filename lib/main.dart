import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokedex_flutter_challenge/injection_container.dart' as di;
import 'package:pokedex_flutter_challenge/presentation/bloc/pokemon/pokemon_bloc.dart';
import 'package:pokedex_flutter_challenge/presentation/bloc/pokemon/pokemon_event.dart';
import 'package:pokedex_flutter_challenge/presentation/screens/home_screen.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await di.init(); // se inicializa la inyección
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pokedex SOLID',
      home: BlocProvider(
        create: (context) => di.sl<PokemonBloc>()..add(const FetchPokemonList()),
        child: const HomeScreen(),
      ),
    );
  }
}
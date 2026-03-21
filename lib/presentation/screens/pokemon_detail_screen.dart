import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/pokemon_entity.dart';
import '../../../core/constants/pokemon_type_colors.dart';
import '../bloc/pokemon_detail/pokemon_detail_bloc.dart';
import '../bloc/pokemon_detail/pokemon_detail_event.dart';
import '../bloc/pokemon_detail/pokemon_detail_state.dart';
import '../../../injection_container.dart';
import '../widgets/pokedex_error_view.dart';
import '../widgets/pokemon_image_carousel.dart';
import '../widgets/pokemon_stat_row.dart';

class PokemonDetailScreen extends StatelessWidget {
  final PokemonEntity pokemon; 

  const PokemonDetailScreen({super.key, required this.pokemon});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<PokemonDetailBloc>()..add(GetPokemonDetailEvent(pokemon.id)),
      child: BlocBuilder<PokemonDetailBloc, PokemonDetailState>(
        builder: (context, state) {
          
          final currentPokemon = (state is PokemonDetailLoaded) ? state.pokemon : pokemon;

          final primaryColor = (currentPokemon.types != null && currentPokemon.types!.isNotEmpty)
              ? pokemonTypeColors[currentPokemon.types!.first.toLowerCase()] ?? Colors.grey
              : Colors.grey[400]!; 

          return Scaffold(
            backgroundColor: primaryColor, 
            body: Stack(
              children: [
                // 1. MARCA DE AGUA
                Positioned(
                  top: 16, right: 20,
                  child: Image.asset(
                    'assets/images/pokeball_watermark.png',
                    height: 220,
                    color: Colors.white.withOpacity(0.2),
                    fit: BoxFit.fill,
                  ),
                ),

                // 2. TARJETA BLANCA DE FONDO
                Positioned(
                  left: 4, right: 4, bottom: 4, top: 280, 
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(top: 60),
                      child: _buildStateContent(context, state, primaryColor), 
                    ),
                  ),
                ),

                // 3. CABECERA
                Positioned(
                  top: 50, left: 20, right: 20,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () => Navigator.pop(context),
                            child: const Icon(Icons.arrow_back, color: Colors.white, size: 30),
                          ),
                          const SizedBox(width: 16),
                          Text(
                            pokemon.name,
                            style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      Text(
                        '#${pokemon.id.toString().padLeft(3, '0')}',
                        style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),

                // 4. IMAGEN / CARRUSEL
                Positioned(
                  top: 130, left: 0, right: 0,
                  child: (state is PokemonDetailLoaded && state.pokemon.spriteUrls != null && state.pokemon.spriteUrls!.isNotEmpty)
                      ? PokemonImageCarousel(
                          images: [state.pokemon.imageUrl, ...state.pokemon.spriteUrls!],
                          heroTag: 'pokemon_image_${state.pokemon.id}',
                        )
                      : Hero(
                          tag: 'pokemon_image_${pokemon.id}',
                          child: Image.network(
                            pokemon.imageUrl,
                            height: 200,
                            fit: BoxFit.contain,
                          ),
                        ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // --- MÉTODOS AUXILIARES DE LA UI ---

  Widget _buildStateContent(BuildContext context, PokemonDetailState state, Color primaryColor) {
    if (state is PokemonDetailLoading || state is PokemonDetailInitial) {
      return Center(child: CircularProgressIndicator(color: primaryColor));
    } else if (state is PokemonDetailLoaded) {
      return _buildDetailContent(state.pokemon, primaryColor);
    } else if (state is PokemonDetailError) {
      return PokedexErrorView(
        message: state.message,
        showImage: false,
        onRetry: () => context.read<PokemonDetailBloc>().add(GetPokemonDetailEvent(pokemon.id)),
      );
    }
    return const SizedBox.shrink();
  }

  Widget _buildDetailContent(PokemonEntity detailPokemon, Color primaryColor) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          // Row de Tipos
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: detailPokemon.types?.map((t) => Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: pokemonTypeColors[t.toLowerCase()] ?? primaryColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                t.toUpperCase(),
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            )).toList() ?? [],
          ),
          const SizedBox(height: 20),

          // Título About
          Text('About', style: TextStyle(color: primaryColor, fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          
          // Contenido About (Peso, Altura, Moves)
          _buildAboutSection(detailPokemon), 
          
          // Descripción del Pokémon (Flavor Text)
          if (detailPokemon.description != null) ...[
            const SizedBox(height: 20),
            Text(
              detailPokemon.description!,
              style: const TextStyle(fontSize: 14, color: Colors.black87, height: 1.5),
              textAlign: TextAlign.justify,
            ),
          ],

          const SizedBox(height: 20),
          
          // Base Stats
          Text('Base Stats', style: TextStyle(color: primaryColor, fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          
          if (detailPokemon.stats != null) ...[
            PokemonStatRow(label: 'HP', value: detailPokemon.stats!['hp'], color: primaryColor),
            PokemonStatRow(label: 'ATK', value: detailPokemon.stats!['attack'], color: primaryColor),
            PokemonStatRow(label: 'DEF', value: detailPokemon.stats!['defense'], color: primaryColor),
            PokemonStatRow(label: 'SATK', value: detailPokemon.stats!['special-attack'], color: primaryColor),
            PokemonStatRow(label: 'SDEF', value: detailPokemon.stats!['special-defense'], color: primaryColor),
            PokemonStatRow(label: 'SPD', value: detailPokemon.stats!['speed'], color: primaryColor),
          ],
        ],
      ),
    );
  }

  Widget _buildAboutSection(PokemonEntity detailPokemon) {
    final String weightStr = detailPokemon.weight != null ? '${(detailPokemon.weight! / 10).toStringAsFixed(1)} kg' : '???';
    final String heightStr = detailPokemon.height != null ? '${(detailPokemon.height! / 10).toStringAsFixed(1)} m' : '???';
    
    final String movesStr = (detailPokemon.moves != null && detailPokemon.moves!.isNotEmpty)
        ? detailPokemon.moves!.map((m) => m[0].toUpperCase() + m.substring(1)).join('\n')
        : '???';

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Column(
          children: [
            Row(
              children: [
                const Icon(Icons.fitness_center, size: 20, color: Colors.black54),
                const SizedBox(width: 8),
                Text(weightStr, style: const TextStyle(fontSize: 14, color: Colors.black87)),
              ],
            ),
            const SizedBox(height: 8),
            const Text('Weight', style: TextStyle(color: Colors.black54, fontSize: 12)),
          ],
        ),
        Container(width: 1, height: 40, color: Colors.grey[300]),
        Column(
          children: [
            Row(
              children: [
                const Icon(Icons.straighten, size: 20, color: Colors.black54),
                const SizedBox(width: 8),
                Text(heightStr, style: const TextStyle(fontSize: 14, color: Colors.black87)),
              ],
            ),
            const SizedBox(height: 8),
            const Text('Height', style: TextStyle(color: Colors.black54, fontSize: 12)),
          ],
        ),
        Container(width: 1, height: 40, color: Colors.grey[300]),
        Column(
          children: [
            Text(movesStr, style: const TextStyle(fontSize: 12, color: Colors.black87), textAlign: TextAlign.center),
            const SizedBox(height: 8),
            const Text('Moves', style: TextStyle(color: Colors.black54, fontSize: 12)),
          ],
        ),
      ],
    );
  }

}
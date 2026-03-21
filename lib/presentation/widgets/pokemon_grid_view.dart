import 'package:flutter/material.dart';
import 'package:pokedex_flutter_challenge/domain/entities/pokemon_entity.dart';
import 'package:pokedex_flutter_challenge/presentation/widgets/pokemon_card.dart';

class PokemonGridView extends StatefulWidget {
  final int crossAxisCount;
  final List<PokemonEntity> pokemonList;

  const PokemonGridView({
    super.key, 
    required this.crossAxisCount, 
    required this.pokemonList
  });

  @override
  State<PokemonGridView> createState() => _PokemonGridViewState();
}

class _PokemonGridViewState extends State<PokemonGridView> {
  final ScrollController _scrollController = ScrollController();
  int _displayCount = 40; // Cantidad inicial para mostrar

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void didUpdateWidget(PokemonGridView oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Si la lista que recibe es diferente (hubo una búsqueda o carga nueva)
    if (oldWidget.pokemonList != widget.pokemonList) {
      setState(() {
        _displayCount = 40; // Reiniciamos el contador visual
      });
      // vuelve al inicio del scroll para que el usuario vea los resultados
      if (_scrollController.hasClients) {
        _scrollController.jumpTo(0.0);
      }
    }
  }

  void _onScroll() {
    // Si llega al 90% del scroll actual, mostramos más elementos
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent * 0.9) {
      if (_displayCount < widget.pokemonList.length) {
        setState(() {
          _displayCount += 40; 
        });
      }
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Se determina cuántos elementos mostrar realmente
    final itemCount = widget.pokemonList.length < _displayCount 
        ? widget.pokemonList.length 
        : _displayCount;

    return GridView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.all(12),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: widget.crossAxisCount,
        childAspectRatio: 0.85,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: itemCount,
      itemBuilder: (context, index) {
        return PokemonCard(pokemonEntity: widget.pokemonList[index]);
      },
    );
  }
}
import 'package:flutter/material.dart';

class PokemonImageCarousel extends StatefulWidget {
  final List<String> images;
  final String heroTag;

  const PokemonImageCarousel({super.key, required this.images, required this.heroTag});

  @override
  State<PokemonImageCarousel> createState() => _PokemonImageCarouselState();
}

class _PokemonImageCarouselState extends State<PokemonImageCarousel> {
  int _currentIndex = 0;

  void _nextImage() {
    setState(() {
      _currentIndex = (_currentIndex + 1) % widget.images.length;
    });
  }

  void _previousImage() {
    setState(() {
      _currentIndex = (_currentIndex - 1 + widget.images.length) % widget.images.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: Stack(
        alignment: Alignment.center,
        children: [
          _currentIndex == 0
              ? Hero(
                  tag: widget.heroTag,
                  child: Image.network(widget.images[_currentIndex], fit: BoxFit.contain, height: 200),
                )
              : Image.network(widget.images[_currentIndex], fit: BoxFit.contain, height: 200),

          if (widget.images.length > 1)
            Positioned(
              left: 20,
              child: GestureDetector(
                onTap: _previousImage,
                child: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 24),
              ),
            ),

          if (widget.images.length > 1)
            Positioned(
              right: 20,
              child: GestureDetector(
                onTap: _nextImage,
                child: const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 24),
              ),
            ),
        ],
      ),
    );
  }
}

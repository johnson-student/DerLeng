import 'package:flutter/material.dart';

import '../models/tourist_place.dart';
import '../widgets/shared/landscape.dart';

class PlaceDetailScreen extends StatelessWidget {
  final TouristPlace place;
  const PlaceDetailScreen(this.place, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Place details')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: AspectRatio(
                  aspectRatio: 2,
                  child: Landscape(place, gallery: true),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                place.name,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 16),
              Text(
                '${place.province}  ·  ${place.category}',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                place.description,
                style: const TextStyle(fontSize: 17, height: 1.6),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

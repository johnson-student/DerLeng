import 'package:flutter/material.dart';

import '../../models/tourist_place.dart';
import 'landscape.dart';

class PlaceCard extends StatelessWidget {
  final TouristPlace place;
  final VoidCallback onTap;
  const PlaceCard(this.place, this.onTap, {super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(child: Landscape(place)),
            ListTile(
              title: Text(
                place.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              subtitle: Text(
                '${place.province}  ·  ${place.category}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: const Icon(Icons.arrow_forward_rounded),
            ),
          ],
        ),
      ),
    );
  }
}

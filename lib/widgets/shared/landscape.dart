import 'package:flutter/material.dart';

import '../../models/tourist_place.dart';

class Landscape extends StatelessWidget {
  final TouristPlace place;
  final bool gallery;
  const Landscape(this.place, {super.key, this.gallery = false});

  @override
  Widget build(BuildContext context) {
    const fallback = ColoredBox(
      color: Color(0xffdaeae2),
      child: Center(child: Icon(Icons.landscape_outlined)),
    );
    if (place.images.isEmpty) return fallback;
    Widget image(String path) => Image.asset(
      path,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => fallback,
    );
    if (!gallery || place.images.length == 1) return image(place.images.first);
    return CarouselView(
      itemExtent: MediaQuery.sizeOf(context).width.clamp(0, 680) - 64,
      itemSnapping: true,
      children: [for (final path in place.images) image(path)],
    );
  }
}

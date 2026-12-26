import 'package:flutter/material.dart';

import '../services/trip_service.dart';
import 'explore_screen.dart';
import 'my_trips_screen.dart';

class LayoutScreen extends StatefulWidget {
  const LayoutScreen({super.key});

  @override
  State<LayoutScreen> createState() => _LayoutScreenState();
}

class _LayoutScreenState extends State<LayoutScreen> {
  // Pass this instance to MyTripsScreen once its constructor accepts it.
  final tripService = TripService();
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('DerLeng')),

      body: IndexedStack(
        index: currentIndex,
        children: [ExploreScreen(tripService), const MyTripsScreen()],
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,

        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Explore'),
          BottomNavigationBarItem(icon: Icon(Icons.luggage), label: 'My Trips'),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../services/trip_service.dart';
import '../services/place_service.dart';
import '../services/trip_planning_service.dart';
import 'explore_screen.dart';
import 'my_trips_screen.dart';

class LayoutScreen extends StatefulWidget {
  const LayoutScreen({super.key});

  @override
  State<LayoutScreen> createState() => _LayoutScreenState();
}

class _LayoutScreenState extends State<LayoutScreen> {
  final planner = TripPlanningService(TripService(), PlaceService());
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('DerLeng')),

      body: IndexedStack(
        index: currentIndex,
        children: [
          ExploreScreen(planner),
          MyTripsScreen(planner: planner),
        ],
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

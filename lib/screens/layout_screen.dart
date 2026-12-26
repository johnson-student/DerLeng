import 'package:derleng_flutter/screens/form/trip_form.dart';
import 'package:derleng_flutter/screens/my_trips_screen.dart';
import 'package:flutter/material.dart';

import 'explore_screen.dart';

class LayoutScreen extends StatefulWidget {
  const LayoutScreen({super.key});

  @override
  State<LayoutScreen> createState() => _LayoutScreenState();
}

class _LayoutScreenState extends State<LayoutScreen> {
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('DerLeng')),

      body: IndexedStack(
        index: currentIndex,
        children: const [ExploreScreen(), MyTripsScreen()],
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

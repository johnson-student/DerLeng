# DerLeng · Screen structure

## Widget tree

The two tabs stay inside the layout. The other three screens open as routes above it. Indentation shows the main widgets and omits some styling wrappers.

```text
main() → runApp → MyApp → MaterialApp
└── LayoutScreen · StatefulWidget
    └── Scaffold
        ├── AppBar · DerLeng
        ├── IndexedStack · currentIndex
        │   ├── 0  ExploreScreen · StatefulWidget
        │   │   └── CustomScrollView
        │   │       ├── SliverToBoxAdapter · filters
        │   │       │   ├── TextField · search
        │   │       │   ├── DropdownButtonFormField · province
        │   │       │   └── ChoiceChip · category
        │   │       ├── SliverGrid.builder → PlaceCard → Landscape + ListTile
        │   │       └── When empty → EmptyStateView + Clear filters
        │   └── 1  MyTripsScreen · StatefulWidget
        │       └── Column
        │           ├── EmptyStateView or ListView.separated
        │           │   └── Dismissible → TripTile
        │           └── IconButton · Create trip
        └── BottomNavigationBar · Explore / My Trips

PlaceDetailScreen · StatelessWidget
└── Scaffold → ListView
    ├── Landscape · attraction gallery
    ├── Text · name, province, category and description
    └── PrimaryActionButton → trip picker or direct add

TripFormScreen · StatefulWidget
└── Scaffold → Form → SingleChildScrollView → Column
    ├── AppTextField × 2 · name and destination
    ├── TextFormField → showDateRangePicker
    └── PrimaryActionButton · Save trip

TripDetailScreen · StatefulWidget
└── Scaffold
    ├── AppBar → IconButton · Edit trip
    └── ListView
        ├── ListTile · destination and dates
        ├── TripAttractionTile → Landscape + remove button
        └── PrimaryActionButton · Add attraction
```

## Questions to practice

| Question | Key point |
| --- | --- |
| Why does Explore keep my search? | IndexedStack keeps the tab mounted. The controller and selected filters belong to its State object. |
| Why can a stateless detail screen add a place? | It receives a planner and delegates the change to that service. It owns no mutable screen state. |
| What does setState do? | It schedules a rebuild. The build method reads the latest data. |
| Why share the planner? | LayoutScreen creates one TripPlanningService with one TripService and one PlaceService. Separate trip services would hold different lists. |
| What survives an app restart? | The bundled attractions remain available. User-created trips are held in memory and disappear. |

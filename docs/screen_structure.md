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

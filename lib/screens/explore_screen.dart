import 'package:flutter/material.dart';

import '../models/tourist_place.dart';
import '../services/trip_planning_service.dart';
import '../models/trip.dart';
import '../widgets/shared/empty_state_view.dart';
import '../widgets/shared/place_card.dart';
import 'place_detail_screen.dart';

class ExploreScreen extends StatefulWidget {
  final TripPlanningService planner;
  final Trip? target;
  const ExploreScreen(this.planner, {super.key, this.target});

  @override
  State<ExploreScreen> createState() {
    return _ExploreScreenState();
  }
}

class _ExploreScreenState extends State<ExploreScreen> {
  final search = TextEditingController();
  String? province, category;

  @override
  void dispose() {
    search.dispose();
    super.dispose();
  }

  void clearFilters() {
    setState(() {
      province = null;
      category = null;
      search.clear();
    });
  }

  void changeProvince(String? value) {
    setState(() {
      province = value;
    });
  }

  void changeCategory(String? value) {
    setState(() {
      category = value;
    });
  }

  int getColumnCount(double width) {
    if (width >= 940) {
      return 3;
    }
    if (width >= 610) {
      return 2;
    }
    return 1;
  }

  Future<void> openPlace(TouristPlace place) async {
    final added = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) =>
            PlaceDetailScreen(place, widget.planner, target: widget.target),
      ),
    );
    if (mounted && added == true && widget.target != null) {
      Navigator.pop(context);
    }
  }

  Widget buildSearchBar(bool compact) {
    final field = TextField(
      controller: search,
      onChanged: (_) => setState(() {}),
      decoration: InputDecoration(
        border: const OutlineInputBorder(),
        hintText: 'Search attractions',
        prefixIcon: const Icon(Icons.search),
        suffixIcon: search.text.isEmpty
            ? null
            : IconButton(
                icon: const Icon(Icons.close),
                onPressed: () {
                  search.clear();
                  setState(() {});
                },
              ),
      ),
    );
    final filter = DropdownButtonFormField<String>(
      key: ValueKey(province),
      initialValue: province,
      isExpanded: true,
      decoration: const InputDecoration(
        prefixIcon: Icon(Icons.location_on_outlined),
      ),
      hint: const Text('All provinces'),
      items: [
        const DropdownMenuItem(value: null, child: Text('All provinces')),
        for (final p in widget.planner.places.getProvinces())
          DropdownMenuItem(value: p, child: Text(p)),
      ],
      onChanged: changeProvince,
    );
    if (compact) {
      return Column(children: [field, const SizedBox(height: 10), filter]);
    }
    return Row(
      children: [
        Expanded(child: field),
        const SizedBox(width: 14),
        SizedBox(width: 270, child: filter),
      ],
    );
  }

  Widget buildCategories() {
    final List<String?> options = [null];
    options.addAll(widget.planner.places.getCategories());
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final option in options)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                shape: const StadiumBorder(),
                showCheckmark: false,
                selectedColor: Theme.of(context).colorScheme.primary,
                label: Text(
                  option ?? 'All',
                  style: TextStyle(
                    color: option == category ? Colors.white : null,
                  ),
                ),
                selected: option == category,
                onSelected: (selected) {
                  if (selected) {
                    changeCategory(option);
                  } else {
                    changeCategory(null);
                  }
                },
              ),
            ),
        ],
      ),
    );
  }

  Widget buildFilters(int count, int columns) {
    final hasFilters =
        province != null || category != null || search.text.isNotEmpty;
    String resultLabel = '$count places';
    if (count == 1) {
      resultLabel = '1 place';
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Explore Cambodia',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 16),
        buildSearchBar(columns == 1),
        const SizedBox(height: 12),
        buildCategories(),
        SizedBox(
          height: 46,
          child: Row(
            children: [
              Text(
                resultLabel,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              if (hasFilters && count > 0)
                TextButton(
                  onPressed: clearFilters,
                  child: const Text('Clear filters'),
                ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final results = widget.planner.places.searchAndFilter(
      query: search.text,
      province: province,
      category: category,
    );
    final columns = getColumnCount(MediaQuery.sizeOf(context).width);
    final body = Center(
      child: SizedBox(
        width: 1160,
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Column(
              children: [
                // Leave room for results when the keyboard is open.
                ConstrainedBox(
                  constraints: BoxConstraints(
                    maxHeight: constraints.maxHeight * 0.7,
                  ),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(20, 22, 20, 12),
                    child: buildFilters(results.length, columns),
                  ),
                ),
                if (results.isEmpty)
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          const EmptyStateView(
                            icon: Icons.search_off,
                            title: 'No places found',
                          ),
                          ElevatedButton(
                            onPressed: clearFilters,
                            child: const Text('Clear filters'),
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  Expanded(
                    child: GridView.builder(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: columns,
                        mainAxisSpacing: 18,
                        crossAxisSpacing: 18,
                        mainAxisExtent: 248,
                      ),
                      itemCount: results.length,
                      itemBuilder: (context, index) {
                        final place = results[index];
                        return PlaceCard(place, () {
                          openPlace(place);
                        });
                      },
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
    final target = widget.target;
    if (target == null) return body;
    return Scaffold(
      appBar: AppBar(title: Text('Add to ${target.title}')),
      body: body,
    );
  }
}

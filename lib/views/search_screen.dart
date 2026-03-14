import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../controllers/weather_controller.dart';
import '../controllers/recent_search_controller.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  List<String> _suggestions = [];

  @override
  Widget build(BuildContext context) {
    final recentSearches = ref.watch(recentSearchProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Search City'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: 'Enter city name...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _controller.clear();
                    setState(() {
                      _suggestions = [];
                    });
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.5),
              ),
              onChanged: (value) async {
                if (value.isNotEmpty) {
                  final suggestions = await ref.read(weatherServiceProvider).getCitySuggestions(value);
                  setState(() {
                    _suggestions = suggestions;
                  });
                } else {
                  setState(() {
                    _suggestions = [];
                  });
                }
              },
              onSubmitted: (value) {
                if (value.isNotEmpty) {
                  ref.read(recentSearchProvider.notifier).addSearch(value);
                  ref.read(weatherControllerProvider.notifier).getWeatherByCity(value);
                  Navigator.pop(context);
                }
              },
            ),
            const SizedBox(height: 20),
            if (_controller.text.isEmpty && recentSearches.isNotEmpty) ...[
              const Text(
                'Recent Searches',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 10,
                children: recentSearches.map((city) {
                  return InputChip(
                    label: Text(city),
                    onPressed: () {
                      ref.read(weatherControllerProvider.notifier).getWeatherByCity(city);
                      ref.read(recentSearchProvider.notifier).addSearch(city);
                      Navigator.pop(context);
                    },
                    onDeleted: () {
                      ref.read(recentSearchProvider.notifier).removeSearch(city);
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
            ],
            Expanded(
              child: ListView.builder(
                itemCount: _suggestions.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: const Icon(Icons.location_city),
                    title: Text(_suggestions[index]),
                    onTap: () {
                      final city = _suggestions[index].split(',')[0];
                      ref.read(recentSearchProvider.notifier).addSearch(city);
                      ref.read(weatherControllerProvider.notifier).getWeatherByCity(city);
                      Navigator.pop(context);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

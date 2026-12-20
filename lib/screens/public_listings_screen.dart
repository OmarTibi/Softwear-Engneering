import 'package:flutter/material.dart';

import '../public_listings.dart';
import 'listing_details_screen.dart';

class PublicListingsScreen extends StatefulWidget {
  const PublicListingsScreen({super.key, required this.load});

  final Future<List<PublicListing>> Function() load;

  @override
  State<PublicListingsScreen> createState() => _PublicListingsScreenState();
}

class _PublicListingsScreenState extends State<PublicListingsScreen> {
  late Future<List<PublicListing>> _listings = widget.load();
  String? _selectedCategory;
  final _search = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _submit(String text) {
    FocusScope.of(context).unfocus();
    setState(() => _query = text.trim().toLowerCase());
  }

  Widget _searchField() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: _search,
        textInputAction: TextInputAction.search,
        onSubmitted: _submit,
        onChanged: (value) {
          if (value.isEmpty) setState(() => _query = '');
        },
        decoration: InputDecoration(
          labelText: 'Search services',
          hintText: 'Name or description',
          border: const OutlineInputBorder(),
          prefixIcon: IconButton(
            tooltip: 'Search',
            icon: const Icon(Icons.search),
            onPressed: () => _submit(_search.text),
          ),
          suffixIcon: ValueListenableBuilder<TextEditingValue>(
            valueListenable: _search,
            builder: (context, value, child) => value.text.isEmpty
                ? const SizedBox.shrink()
                : IconButton(
                    tooltip: 'Clear search',
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _search.clear();
                      _submit('');
                    },
                  ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Services')),
      body: SafeArea(
        child: FutureBuilder<List<PublicListing>>(
          future: _listings,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError || snapshot.requireData.isEmpty) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(snapshot.hasError
                        ? 'Could not load services.'
                        : 'No services are available yet.'),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          _listings = widget.load();
                        });
                      },
                      child: Text(snapshot.hasError ? 'Try again' : 'Refresh'),
                    ),
                  ],
                ),
              );
            }
            final all = snapshot.requireData;
            final categories = all
                .map((s) => s.category)
                .whereType<String>()
                .where((name) => name.isNotEmpty)
                .toSet()
                .toList()
              ..sort();
            final services = all.where((s) {
              if (_selectedCategory != null &&
                  s.category != _selectedCategory) {
                return false;
              }
              return _query.isEmpty ||
                  s.title.toLowerCase().contains(_query) ||
                  s.description.toLowerCase().contains(_query);
            }).toList();
            final headerCount = categories.isEmpty ? 1 : 2;
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: headerCount + (services.isEmpty ? 1 : services.length),
              itemBuilder: (context, index) {
                if (index == 0) return _searchField();
                if (index < headerCount) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: [
                        for (final category in <String?>[null, ...categories])
                          ChoiceChip(
                            label: Text(category ?? 'All services'),
                            selected: category == _selectedCategory,
                            onSelected: (_) => setState(() {
                              _selectedCategory = category;
                            }),
                          ),
                      ],
                    ),
                  );
                }
                if (services.isEmpty) {
                  return const Center(
                      child: Text('No matching services. Try another search.'));
                }
                final service = services[index - headerCount];
                return Card(
                  child: ListTile(
                    leading: const Icon(Icons.storefront_outlined),
                    title: Text(service.title),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => ListingDetailsScreen(service: service),
                      ),
                    ),
                    subtitle: service.description.isEmpty
                        ? null
                        : Text(service.description,
                            maxLines: 2, overflow: TextOverflow.ellipsis),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

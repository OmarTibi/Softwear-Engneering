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
            final services = _selectedCategory == null
                ? all
                : all.where((s) => s.category == _selectedCategory).toList();
            final headerCount = categories.isEmpty ? 0 : 1;
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: services.length + headerCount,
              itemBuilder: (context, index) {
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

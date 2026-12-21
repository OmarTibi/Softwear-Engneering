import 'package:flutter/material.dart';

import '../public_listings.dart';
import 'listing_details_screen.dart';
import 'price_filter_dialog.dart';

class PublicListingsScreen extends StatefulWidget {
  const PublicListingsScreen({super.key, required this.load});

  final Future<List<PublicListing>> Function() load;

  @override
  State<PublicListingsScreen> createState() => _PublicListingsScreenState();
}

class _PublicListingsScreenState extends State<PublicListingsScreen> {
  late Future<List<PublicListing>> _listings = widget.load();
  String? _selectedCategory;
  PriceFilter? _price;

  double? _minRating;

  Widget _ratingFilter() {
    return PopupMenuButton<double>(
      tooltip: 'Filter by rating',
      onSelected: (value) {
        setState(() {
          _minRating = value == 0 ? null : value;
        });
      },
      itemBuilder: (context) => const [
        PopupMenuItem(value: 0.0, child: Text('All ratings')),
        PopupMenuItem(value: 3.0, child: Text('3.0 ★ & above')),
        PopupMenuItem(value: 4.0, child: Text('4.0 ★ & above')),
        PopupMenuItem(value: 4.5, child: Text('4.5 ★ & above')),
        PopupMenuItem(value: 4.7, child: Text('4.7 ★ & above')),
        PopupMenuItem(value: 5.0, child: Text('5.0 ★')),
      ],
      child: Chip(
        avatar: const Icon(
          Icons.star_rounded,
          color: Colors.amber,
          size: 20,
        ),
        label: Text(
          _minRating == null ? 'Rating' : '${_minRating!.toStringAsFixed(1)}+',
        ),
      ),
    );
  }

  Future<void> _editPrice(List<String> currencies) async {
    final result = await showDialog<PriceFilter>(
      context: context,
      builder: (_) =>
          PriceFilterDialog(currencies: currencies, current: _price),
    );
    if (mounted && result != null) setState(() => _price = result);
  }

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
            final currencies = all
                .where((s) => s.price != null)
                .map((s) => s.currency)
                .whereType<String>()
                .toSet()
                .toList()
              ..sort();
            final services = all.where((s) {
              if (_price != null && !_price!.matches(s)) return false;
              if (_minRating != null &&
                  (s.rating == null || s.rating! < _minRating!)) {
                return false;
              }
              if (_selectedCategory != null &&
                  s.category != _selectedCategory) {
                return false;
              }
              return _query.isEmpty ||
                  s.title.toLowerCase().contains(_query) ||
                  s.description.toLowerCase().contains(_query);
            }).toList();
            const headerCount = 2;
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
                        _ratingFilter(),
                        if (currencies.isNotEmpty)
                          InputChip(
                            avatar: const Icon(Icons.tune, size: 18),
                            label: Text(_price?.label ?? 'Price range'),
                            onPressed: () => _editPrice(currencies),
                            deleteButtonTooltipMessage: 'Clear price filter',
                            onDeleted: _price == null
                                ? null
                                : () => setState(() => _price = null),
                          ),
                        if (categories.isNotEmpty)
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
                  return Center(
                    child: Text(
                      _minRating != null
                          ? 'No matching services. Try another rating.'
                          : _price != null
                              ? 'No matching services. Try another price range.'
                              : 'No matching services. Try another search.',
                    ),
                  );
                }
                final service = services[index - headerCount];
                return Card(
                  child: ListTile(
                    leading: const Icon(Icons.storefront_outlined),
                    title: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(service.title),
                          if (service.rating != null)
                            Row(
                              children: [
                                const Icon(
                                  Icons.star_rounded,
                                  color: Colors.amber,
                                  size: 18,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '${service.rating!.toStringAsFixed(1)} / 5',
                                  style: Theme.of(context).textTheme.labelLarge,
                                ),
                              ],
                            ),
                          if (service.price != null && service.currency != null)
                            Text(
                                '${service.currency} ${service.price!.toStringAsFixed(2)}',
                                style: Theme.of(context).textTheme.labelLarge),
                        ]),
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

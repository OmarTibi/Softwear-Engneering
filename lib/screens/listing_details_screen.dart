import 'package:flutter/material.dart';

import '../public_listings.dart';

class ListingDetailsScreen extends StatelessWidget {
  const ListingDetailsScreen({super.key, required this.service});

  final PublicListing service;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Service details')),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                if (service.photos.isNotEmpty) ...[
                  _Gallery(photos: service.photos),
                  const SizedBox(height: 20),
                ],
                Text(service.title, style: theme.textTheme.headlineMedium),
                if (service.price != null || service.rating != null) ...[
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 24,
                    runSpacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      if (service.price != null)
                        Text(
                          '${service.currency ?? ''} ${service.price!.toStringAsFixed(2)}'
                              .trim(),
                          style: theme.textTheme.titleLarge?.copyWith(
                            color: theme.colorScheme.primary,
                          ),
                        ),
                      if (service.rating != null)
                        Row(mainAxisSize: MainAxisSize.min, children: [
                          Icon(Icons.star_rounded,
                              color: Colors.amber.shade800),
                          const SizedBox(width: 4),
                          Text('${service.rating!.toStringAsFixed(1)} / 5',
                              style: theme.textTheme.titleMedium),
                        ]),
                    ],
                  ),
                ],
                if (service.description.trim().isNotEmpty) ...[
                  const SizedBox(height: 24),
                  Text('About this service',
                      style: theme.textTheme.titleMedium),
                  const SizedBox(height: 8),
                  Text(service.description, style: theme.textTheme.bodyLarge),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Gallery extends StatefulWidget {
  const _Gallery({required this.photos});
  final List<String> photos;

  @override
  State<_Gallery> createState() => _GalleryState();
}

class _GalleryState extends State<_Gallery> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    final count = widget.photos.length;
    return Column(children: [
      ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: AspectRatio(
          aspectRatio: 16 / 9,
          child: Image.network(
            widget.photos[index],
            fit: BoxFit.cover,
            semanticLabel: 'Service photo ${index + 1} of $count',
            errorBuilder: (_, error, stack) =>
                const Center(child: Text('Photo unavailable')),
          ),
        ),
      ),
      if (count > 1)
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          IconButton(
            tooltip: 'Previous photo',
            onPressed: () => setState(() => index = (index - 1) % count),
            icon: const Icon(Icons.chevron_left),
          ),
          Text('${index + 1} / $count'),
          IconButton(
            tooltip: 'Next photo',
            onPressed: () => setState(() => index = (index + 1) % count),
            icon: const Icon(Icons.chevron_right),
          ),
        ]),
    ]);
  }
}

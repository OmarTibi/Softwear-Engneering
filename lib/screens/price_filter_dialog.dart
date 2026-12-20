import 'package:flutter/material.dart';

import '../public_listings.dart';

class PriceFilter {
  const PriceFilter(this.currency, this.min, this.max);

  final String currency;
  final double? min;
  final double? max;

  bool matches(PublicListing listing) {
    final price = listing.price;
    return price != null &&
        listing.currency == currency &&
        (min == null || price >= min!) &&
        (max == null || price <= max!);
  }

  String get label {
    final low = min?.toStringAsFixed(2);
    final high = max?.toStringAsFixed(2);
    if (low == null) return '$currency ≤ $high';
    if (high == null) return '$currency ≥ $low';
    return '$currency $low – $high';
  }
}

class PriceFilterDialog extends StatefulWidget {
  const PriceFilterDialog({super.key, required this.currencies, this.current});
  final List<String> currencies;
  final PriceFilter? current;

  @override
  State<PriceFilterDialog> createState() => _PriceFilterDialogState();
}

class _PriceFilterDialogState extends State<PriceFilterDialog> {
  late String currency = widget.current?.currency ?? widget.currencies.first;
  late String low = widget.current?.min?.toStringAsFixed(2) ?? '';
  late String high = widget.current?.max?.toStringAsFixed(2) ?? '';
  String? error;

  void apply() {
    final amount = RegExp(r'^\d{1,10}(\.\d{1,2})?$');
    if (low.isEmpty && high.isEmpty) {
      setState(() => error = 'Enter at least one price.');
      return;
    }
    if ([low, high].any((s) => s.isNotEmpty && !amount.hasMatch(s))) {
      setState(
          () => error = 'Use a non-negative price with up to two decimals.');
      return;
    }
    final min = double.tryParse(low);
    final max = double.tryParse(high);
    if (min != null && max != null && min > max) {
      setState(() => error = 'Minimum cannot exceed maximum.');
      return;
    }
    Navigator.pop(context, PriceFilter(currency, min, max));
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Price range'),
      scrollable: true,
      content: Column(mainAxisSize: MainAxisSize.min, children: [
        DropdownButton<String>(
          value: currency,
          isExpanded: true,
          items: [
            for (final code in widget.currencies)
              DropdownMenuItem(value: code, child: Text(code)),
          ],
          onChanged: widget.currencies.length == 1
              ? null
              : (code) => setState(() => currency = code!),
        ),
        for (final isMin in [true, false])
          TextFormField(
            initialValue: isMin ? low : high,
            decoration:
                InputDecoration(labelText: isMin ? 'Minimum' : 'Maximum'),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            onChanged: (value) {
              if (isMin) {
                low = value.trim();
              } else {
                high = value.trim();
              }
            },
          ),
        if (error != null)
          Text(error!,
              style: TextStyle(color: Theme.of(context).colorScheme.error)),
      ]),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel')),
        FilledButton(onPressed: apply, child: const Text('Apply')),
      ],
    );
  }
}

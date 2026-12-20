import 'package:supabase_flutter/supabase_flutter.dart';

class PublicListing {
  const PublicListing(
    this.title,
    this.description, {
    this.photos = const [],
    this.price,
    this.currency,
    this.rating,
    this.category,
  });

  factory PublicListing.fromRow(Map<String, dynamic> row) {
    final photos = (row['photo_urls'] as List? ?? const [])
        .whereType<String>()
        .where((url) {
      final uri = Uri.tryParse(url);
      return uri != null && uri.scheme == 'https' && uri.host.isNotEmpty;
    }).toList();
    return PublicListing(
      row['title'] as String,
      row['description'] as String,
      photos: photos,
      price: row['price'] as num?,
      currency: row['currency'] as String?,
      rating: row['rating'] as num?,
      category: (row['category'] as String?)?.trim(),
    );
  }

  final String title;
  final String description;
  final List<String> photos;
  final num? price;
  final String? currency;
  final num? rating;
  final String? category;
}

Future<List<PublicListing>> fetchPublicListings() async {
  final rows = await Supabase.instance.client
      .from('listings')
      .select()
      .eq('is_published', true)
      .order('title')
      .order('id');
  return rows.map(PublicListing.fromRow).toList();
}

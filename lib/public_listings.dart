import 'package:supabase_flutter/supabase_flutter.dart';

class PublicListing {
  const PublicListing(this.title, this.description);

  final String title;
  final String description;
}

Future<List<PublicListing>> fetchPublicListings() async {
  final rows = await Supabase.instance.client
      .from('listings')
      .select('title, description')
      .eq('is_published', true)
      .order('title')
      .order('id');
  return rows
      .map((row) => PublicListing(
            row['title'] as String,
            row['description'] as String,
          ))
      .toList();
}

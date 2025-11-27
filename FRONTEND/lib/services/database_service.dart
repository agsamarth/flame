import 'package:supabase_flutter/supabase_flutter.dart';

class DatabaseService {
  // Singleton instance
  static final DatabaseService _instance = DatabaseService._internal();
  factory DatabaseService() => _instance;
  DatabaseService._internal();

  final SupabaseClient _client = Supabase.instance.client;

  // --- Hotspots ---

  Future<List<Map<String, dynamic>>> getHotspots() async {
    try {
      final response = await _client.from('hotspots').select();
      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      // Return mock data if table doesn't exist or error occurs
      print('Error fetching hotspots: $e');
      return [
        {
          'region_name': 'Mock Region A',
          'status': 'safe',
          'latitude': 30.7333,
          'longitude': 76.7794,
        },
      ];
    }
  }

  // --- User Profile ---

  Future<Map<String, dynamic>?> getUserProfile(String userId) async {
    try {
      final response = await _client
          .from('profiles')
          .select()
          .eq('id', userId)
          .maybeSingle();
      return response;
    } catch (e) {
      print('Error fetching profile: $e');
      return null;
    }
  }

  // --- Marketplace ---

  Future<List<Map<String, dynamic>>> getMarketplaceListings() async {
    try {
      final response = await _client.from('marketplace').select();
      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      print('Error fetching listings: $e');
      return [];
    }
  }
}

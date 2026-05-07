import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseConfig {
  static Future<void> initialize() async {
    await Supabase.initialize(
      url: 'https://hqjaasnzamltvoujrstm.supabase.co', // Reemplaza con tu URL
      anonKey: 'sb_publishable_nw3Nzzeuz4Kz1xKpD4EwKw_BvsFFPLy', // Reemplaza con tu anon key
    );
  }
  
  static SupabaseClient get client => Supabase.instance.client;
}
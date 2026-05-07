import 'package:supabase_flutter/supabase_flutter.dart';
import '../supabase_config.dart';
import '../models/user_model.dart';

class AuthService {
  final SupabaseClient _supabase = SupabaseConfig.client;
  
  // Iniciar sesión con Google
  Future<void> signInWithGoogle() async {
    try {
      await _supabase.auth.signInWithOAuth(
        OAuthProvider.google,
        redirectTo: 'io.supabase.flutter://login-callback',
      );
    } catch (e) {
      print('Error en login con Google: $e');
      rethrow;
    }
  }
  
  // Cerrar sesión
  Future<void> signOut() async {
    await _supabase.auth.signOut();
  }
  
  // Obtener usuario actual
  UserModel? getCurrentUser() {
    final user = _supabase.auth.currentUser;
    if (user != null) {
      return UserModel.fromJson(user.toJson());
    }
    return null;
  }
  
  // Verificar si hay sesión activa
  bool isUserLoggedIn() {
    return _supabase.auth.currentUser != null;
  }
}
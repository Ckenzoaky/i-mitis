
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final SupabaseClient supabase = Supabase.instance.client;

  // INSCRIPTION
  Future<AuthResponse> inscription({
    required String nom,
    required String email,
    required String password,
  }) async {
    final response = await supabase.auth.signUp(
      email: email.trim(),
      password: password,
      data: {'name': nom},
    );

    // Enregistrement du profil si une session est disponible
    if (response.session != null && response.user != null) {
      await supabase.from('profiles').upsert({
        'id': response.user!.id,
        'name': nom,
        'email': email.trim(),
        'avatar_url': null,
      });
    }

    return response;
  }

  // CONNEXION
  Future<AuthResponse> connexion({
    required String email,
    required String password,
  }) async {
    return await supabase.auth.signInWithPassword(
      email: email.trim(),
      password: password,
    );
  }

  // DECONNEXION
  Future<void> deconnexion() async {
    await supabase.auth.signOut();
  }

  // UTILISATEUR CONNECTE
  User? get utilisateurConnecte {
    return supabase.auth.currentUser;
  }
}

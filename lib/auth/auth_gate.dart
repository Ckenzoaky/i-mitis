import 'package:flutter/material.dart';
import 'package:mitis/controllers/scaffold.dart';
import 'package:mitis/views/pages/start/inscription.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    final supabase = Supabase.instance.client;

    return StreamBuilder<AuthState>(
      stream: supabase.auth.onAuthStateChange,
      builder: (context, snapshot) {
        debugPrint(
          'SESSION SUPABASE : ${supabase.auth.currentSession != null}',
        );

        debugPrint('UTILISATEUR : ${supabase.auth.currentUser?.email}');
        // Vérifie la session actuelle ou celle reçue après confirmation.
        final session = snapshot.data?.session ?? supabase.auth.currentSession;

        if (session != null) {
          return MyScaffoldPagState();
        }

        if (snapshot.hasError) {
          return const Scaffold(
            body: Center(
              child: Text('Erreur de vérification de la connexion.'),
            ),
          );
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        return const Inscription();
      },
    );
  }
}

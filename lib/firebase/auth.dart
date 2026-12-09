/*import 'package:firebase_auth/firebase_auth.dart';

//CONFIGURATION DE L'AUTHENTIFICATION
class Auth {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  User? get currentUser => _firebaseAuth.currentUser;

  Stream<User?> get authStateChanges => _firebaseAuth.authStateChanges();

  //CONNECTION AVEC LE MAIL ET LE MOT DE PASSE
  Future<void> loginWithEmailAndPassword(String email, String password) async {
    await _firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  //DECONNEXION
  Future<void> logout() async {
    await _firebaseAuth.signOut();
  }

  //CREATION D'UN COMPTE AVEC LE MAIL ET LE MOT DE PASSE

  Future<void> createUserWithEmailAndPassword(
    String email,
    String password,
  ) async {
    await _firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
  }
}*/

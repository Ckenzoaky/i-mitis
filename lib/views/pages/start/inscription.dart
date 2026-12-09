import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitis/views/components/bot/my_sign_in_button.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// Page d'inscription pour les utilisateurs qui se connecte pour la premiere fois.
// Si l'utilisateur à un compte, il va sauter directement la page d'inscription et aller directement à la page d'accueil;
class Inscription extends StatefulWidget {
  const Inscription({super.key});

  @override
  State<Inscription> createState() => _InscriptionState();
}

class _InscriptionState extends State<Inscription> {
  // Pour liberer les controluers
  @override
  void dispose() {
    nomController.dispose();
    prenomController.dispose();
    ageController.dispose();
    telephoneController.dispose();
    antecedentsController.dispose();
    emailController.dispose();
    passwordController.dispose();

    super.dispose();
  }

  // mise place de la fonction pour recuperer les données de l'utilisateur
  // les antecedants seront mis a coté dans une table securisé

  Future<void> creerCompte() async {
    final nom = nomController.text.trim();
    final prenom = prenomController.text.trim();
    final age = ageController.text.trim();
    final telephone = telephoneController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text;

    if (nom.isEmpty ||
        prenom.isEmpty ||
        age.isEmpty ||
        telephone.isEmpty ||
        email.isEmpty ||
        password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Veuillez remplir tous les champs obligatoires.'),
        ),
      );
      return;
    }

    if (int.tryParse(age) == null || int.parse(age) <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Veuillez saisir un âge valide.')),
      );
      return;
    }

    if (password.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Le mot de passe doit contenir au moins 6 caractères.'),
        ),
      );
      return;
    }

    setState(() => isLoading = true);

    try {
      final supabase = Supabase.instance.client;

      final response = await supabase.auth.signUp(
        email: email,
        password: password,

        // chemin de redirection apres le message de confirmation
        emailRedirectTo: 'mitis://login-callback',
        // date pour enregistré les information
        data: {
          'name': '$nom $prenom',
          'age': int.parse(age),
          'phone': telephone,
        },
      );

      if (!mounted) return;

      if (response.session != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Votre compte a été créé avec succès !'),
          ),
        );

        Navigator.pushReplacementNamed(context, '/PageStart');
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Inscription enregistrée. Vérifiez votre email pour confirmer votre compte.',
            ),
          ),
        );
      }
    } on AuthException catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.message)));
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Une erreur est survenue : $e')));
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  // ajout de controleur pour que cela soit interactif avec supabase
  final nomController = TextEditingController();
  final prenomController = TextEditingController();
  final ageController = TextEditingController();
  final telephoneController = TextEditingController();
  final antecedentsController = TextEditingController();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool isLoading = false;
  // fin des controler
  // mise en place des couleurs
  // couleur utiliser comme couleur principale
  static const Color vert = Color.fromRGBO(118, 170, 70, 1.0);
  //couleur à l'interrieure des cartes

  //fin de couleur
  @override
  Widget build(BuildContext context) {
    // Mise en place du corps
    return Scaffold(
      backgroundColor: Color((0xffffffff)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            //conteneur du titre de la page d'inscription
            Column(
              children: [
                Container(
                  // la hauteur du conteneur du titre de la page d'inscription
                  height: 100.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    // couleur de fond du conteneur du titre de la page d'inscription
                    color: const Color.fromRGBO(118, 170, 70, 1.0),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(50.0.r),
                      bottomRight: Radius.circular(50.0.r),
                    ),
                  ),
                  padding: const EdgeInsets.only(top: 30),
                  child: Center(
                    child: Text(
                      "INFOMATIONS PERSONNELLES",
                      style: Theme.of(context).textTheme.titleLarge!.copyWith(
                        fontWeight: FontWeight.w800,
                        fontSize: 20.sp,
                        color: Color(0xffFFFFFF),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            // espacement entre le titre de la page d'inscription et le formulaire d'inscription
            SizedBox(height: 25.h),
            // fin de l'espacement entre le titre de la page d'inscription et le formulaire d'inscription
            //conteneur du formulaire d'inscription
            Container(
              // la largeur du conteneur du formulaire d'inscription
              padding: EdgeInsets.all(10),
              child: Column(
                children: [
                  TextFormField(
                    controller: nomController,
                    // couleur du curseur du champ de texte
                    cursorColor: vert,
                    decoration: InputDecoration(
                      focusedBorder: OutlineInputBorder(
                        // bordure du champ de texte lorsqu'il est sélectionné
                        borderRadius: BorderRadius.circular(100.r),
                        borderSide: BorderSide(
                          // couleur de la bordure du champ de texte lorsqu'il est sélectionné
                          color: vert,
                          width: 1.5,
                        ),
                      ),
                      prefixIcon: Icon(Icons.account_circle),
                      hintText: "Votre Nom",
                      hintStyle: TextStyle(color: Colors.grey[600]),
                      labelText: "Nom :",
                      labelStyle: TextStyle(color: Colors.grey[600]),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(100.r),
                      ),
                    ),
                  ),
                  // espacement entre les champs du formulaire d'inscription
                  SizedBox(height: 10.h),
                  // espacement entre les champs du formulaire d'inscription
                  TextFormField(
                    controller: prenomController,
                    // couleur du curseur du champ de texte
                    cursorColor: const Color.fromRGBO(118, 170, 70, 1.0),
                    decoration: InputDecoration(
                      focusedBorder: OutlineInputBorder(
                        // bordure du champ de texte lorsqu'il est sélectionné
                        borderRadius: BorderRadius.circular(100.r),
                        borderSide: BorderSide(
                          // couleur de la bordure du champ de texte lorsqu'il est sélectionné
                          color: const Color.fromRGBO(118, 170, 70, 1.0),
                          width: 1.5,
                        ),
                      ),
                      prefixIcon: Icon(Icons.account_circle),
                      hintText: "Votre Prenom",
                      hintStyle: TextStyle(color: Colors.grey[600]),
                      labelText: "Prenom :",
                      labelStyle: TextStyle(color: Colors.grey[600]),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(100.r),
                      ),
                    ),
                  ),
                  // espacement entre les champs du formulaire d'inscription
                  SizedBox(height: 10.h),
                  // fin de l'espacement entre les champs du formulaire d'inscription
                  TextField(
                    controller: ageController,
                    // type de clavier pour le champ de texte
                    cursorColor: const Color.fromRGBO(118, 170, 70, 1.0),
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      focusedBorder: OutlineInputBorder(
                        // bordure du champ de texte lorsqu'il est sélectionné
                        borderRadius: BorderRadius.circular(100.r),
                        borderSide: BorderSide(
                          // couleur de la bordure du champ de texte lorsqu'il est sélectionné
                          color: const Color.fromRGBO(118, 170, 70, 1.0),
                          width: 1.5,
                        ),
                      ),
                      prefixIcon: Icon(Icons.calendar_month),
                      labelText: "Age :",
                      labelStyle: TextStyle(color: Colors.grey[600]),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(100.r),
                      ),
                    ),
                  ),
                  // espacement entre les champs du formulaire d'inscription
                  SizedBox(height: 10.h),
                  // fin de l'espacement entre les champs du formulaire d'inscription
                  TextFormField(
                    controller: telephoneController,
                    keyboardType: TextInputType.number,
                    cursorColor: const Color.fromRGBO(118, 170, 70, 1.0),
                    decoration: InputDecoration(
                      focusedBorder: OutlineInputBorder(
                        // bordure du champ de texte lorsqu'il est sélectionné
                        borderRadius: BorderRadius.circular(100.r),
                        borderSide: BorderSide(
                          // couleur de la bordure du champ de texte lorsqu'il est sélectionné
                          color: const Color.fromRGBO(118, 170, 70, 1.0),
                          width: 1.5,
                        ),
                      ),
                      prefixIcon: Icon(Icons.phone),
                      hintText: "Votre Numero de telephone",
                      hintStyle: TextStyle(color: Colors.grey[600]),
                      labelText: "Tel :",
                      labelStyle: TextStyle(color: Colors.grey[600]),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(100.r),
                      ),
                    ),
                  ),
                  // espacement entre les champs du formulaire d'inscription
                  SizedBox(height: 10.h),
                  TextFormField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.email),
                      labelText: 'Adresse email',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(100.r),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(100.r),
                        borderSide: const BorderSide(color: vert),
                      ),
                    ),
                  ),

                  SizedBox(height: 10.h),

                  TextFormField(
                    controller: passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.lock),
                      labelText: 'Mot de passe',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(100.r),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(100.r),
                        borderSide: const BorderSide(color: vert),
                      ),
                    ),
                  ),
                  // fin de l'espacement entre les champs du formulaire d'inscription
                  // espacement entre les champs du formulaire d'inscription
                  SizedBox(height: 10.h),
                  // fin de l'espacement entre les champs du formulaire d'inscription
                  TextFormField(
                    controller: antecedentsController,
                    maxLines: 3,
                    cursorColor: const Color.fromRGBO(118, 170, 70, 1.0),
                    decoration: InputDecoration(
                      focusedBorder: OutlineInputBorder(
                        // bordure du champ de texte lorsqu'il est sélectionné
                        borderRadius: BorderRadius.circular(15.r),
                        borderSide: BorderSide(
                          // couleur de la bordure du champ de texte lorsqu'il est sélectionné
                          color: const Color.fromRGBO(118, 170, 70, 1.0),
                          width: 1.5,
                        ),
                      ),
                      prefixIcon: Icon(Icons.medical_information),
                      hintText: "Antecedants Medicaux",
                      hintStyle: TextStyle(color: Colors.grey[600]),
                      labelText: "Antecedants Medicaux",
                      labelStyle: TextStyle(color: Colors.grey[600]),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15.r),
                      ),
                    ),
                  ),
                  //LE FIN DU FORMULAIRE
                  //DEBUT DU BOUTTON
                  SizedBox(height: 30.h),
                  //DEBUT DU BOUTTON DE CONNEXION
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      // MISE EN PLACE DU BOUTON DE CONNEXION
                      // Bouton de connexion pour l'utilisateur qui n'a pas encore de compte et qui veut se connecter pour la premiere fois
                      Column(
                        children: [
                          MySignInButton(
                            text:
                                isLoading
                                    ? 'Inscription...'
                                    : 'Créer mon compte',
                            onTap: () {
                              if (!isLoading) creerCompte();
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                  //FIN DU BOUTTON
                  //MARGE ENTRE LE BOUTTON
                  SizedBox(height: 15.h),
                  //FIN DE LA MARGE ENTRE LE BOUTTON
                  // LIGNE DE SEPARATION ET TEXTE
                  Row(
                    children: [
                      Expanded(child: Divider(thickness: 3)),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: Text(
                          "Ou continuer avec",
                          style: Theme.of(
                            context,
                          ).textTheme.titleMedium!.copyWith(
                            fontWeight: FontWeight.w800,
                            fontSize: 16.sp,
                            color: const Color.fromRGBO(118, 170, 70, 1.0),
                          ),
                        ),
                      ),
                      Expanded(child: Divider(thickness: 3)),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  //MARGE ENTRE LE BOUTTON
                  //FIN DE LA MARGE ENTRE LE BOUTTON
                  //DEBUT DES BOUTONS POUR LA CONNECTION
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pushNamed(context, '/PageStart'),
                        child: Container(
                          padding: EdgeInsets.all(10),
                          child: Image.asset(
                            "assets/images/google.png",
                            height: 39.h,
                          ),
                        ),
                      ),
                      // espacement entre les deux boutons de connection
                      SizedBox(width: 50.w),
                      // image de bouton de connection avec apple
                      GestureDetector(
                        onTap: () => Navigator.pushNamed(context, '/PageStart'),
                        child: Container(
                          padding: EdgeInsets.all(10),
                          child: Image.asset(
                            "assets/images/apple.png",
                            height: 45.h,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

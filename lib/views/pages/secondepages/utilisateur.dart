import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Utilisateur extends StatefulWidget {
  const Utilisateur({super.key});

  @override
  State<Utilisateur> createState() => _UtilisateurState();
}

class _UtilisateurState extends State<Utilisateur> {
  // mise en place des couleurs
  // couleur utiliser comme couleur principale
  static const Color vert = Color.fromRGBO(118, 170, 70, 1.0);
  //couleur à l'interrieure des cartes
  // couleur de background
  static const bgdcolor = Color(0xffFFFFFF);

  // ici c'est pour que les elements de l'inscription
  //soit directement dans notre profil apres enregistrement
  // ici on met deja en place les controleurs pour la suite
  final TextEditingController nomController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController telephoneController = TextEditingController();
  //Charger la photo enregistrée lors des prochaines ouvertures
  // ici en charge la photo deja enregistre sur notre supabase
  Future<void> chargerProfil() async {
    final supabase = Supabase.instance.client;
    final user = supabase.auth.currentUser;

    if (user == null) return;

    try {
      final profil =
          await supabase
              .from('profils')
              .select('name, email, age, phone, avatar_url')
              .eq('id', user.id)
              .maybeSingle();
      // mise en place pour que les informations d'inscription soient syncrhoniser
      // a voir
      if (!mounted) return;

      if (profil != null) {
        setState(() {
          nomController.text = profil['name']?.toString() ?? '';
          ageController.text = profil['age']?.toString() ?? '';
          emailController.text = profil['email']?.toString() ?? '';
          telephoneController.text = profil['phone']?.toString() ?? '';
          avatarUrl = profil['avatar_url']?.toString();
        });
      }
    } catch (e) {
      debugPrint('Erreur chargement profil : $e');
    }
  }

  // ici c'est pour changer les etats de l'application
  //
  @override
  void initState() {
    super.initState();
    chargerProfil();
  }

  // ici c'est pour ajouter les informations d'inscription sur le profil
  // mise a disposition du changement de structure
  @override
  void dispose() {
    nomController.dispose();
    ageController.dispose();
    emailController.dispose();
    telephoneController.dispose();
    super.dispose();
  }

  // ici c'est pour telecharger la photo
  // Ajouter la fonction de sélection et d'envoi de photo
  final ImagePicker _picker = ImagePicker();

  bool isUploading = false;
  String? avatarUrl;

  Future<void> choisirPhoto() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );

      if (image == null) return;

      await envoyerPhoto(image);
    } catch (e) {
      debugPrint('Erreur sélection photo : $e');
    }
  }

  Future<void> envoyerPhoto(XFile image) async {
    final supabase = Supabase.instance.client;
    final user = supabase.auth.currentUser;
    // ici c'est juste pour recupere les informations dans la console voir si
    // un utilisateur est connecter et voir si tout fonction bien
    debugPrint('USER ID : ${user?.id}');
    debugPrint('SESSION : ${supabase.auth.currentSession != null}');
    debugPrint('TOKEN : ${supabase.auth.currentSession?.accessToken != null}');
    // fin du test

    if (user == null) {
      debugPrint('Utilisateur non connecté');
      return;
    }
    // ici c'est la permission pour telecharger tous les
    //formats possible lorsqu'on ajouter une photo de profile
    final extension = image.name.split('.').last.toLowerCase();

    if (!['jpg', 'jpeg', 'png'].contains(extension)) {
      debugPrint('Format accepté : JPG, JPEG et PNG');
      return;
    }

    final mimeType = extension == 'png' ? 'image/png' : 'image/jpeg';

    setState(() => isUploading = true);

    try {
      final Uint8List bytes = await image.readAsBytes();

      final chemin = '${user.id}/profil.$extension';

      await supabase.storage
          .from('avatars')
          .uploadBinary(
            chemin,
            bytes,
            fileOptions: FileOptions(contentType: mimeType, upsert: true),
          );

      final nouvelleUrl = supabase.storage.from('avatars').getPublicUrl(chemin);

      final profil =
          await supabase
              .from('profils')
              .upsert({
                'id': user.id,
                'name': user.userMetadata?['name'],
                'email': user.email,
                'avatar_url': nouvelleUrl,
              }, onConflict: 'id')
              .select('id, avatar_url')
              .single();

      debugPrint('Profil enregistré : ${profil['avatar_url']}');

      if (!mounted) return;

      setState(() {
        avatarUrl = nouvelleUrl;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Photo de profil mise à jour !')),
      );
    } catch (e) {
      debugPrint('Erreur envoi photo : $e');

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Impossible de modifier la photo : $e')),
      );
    } finally {
      if (mounted) {
        setState(() => isUploading = false);
      }
    }
  }

  bool isObscurePassword = true;

  // FIN DES FONCTION ET CLASSE
  // DEBUT DE CODE ET CORPS DU CODE
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: vert,
        title: Text(
          'Mon Profil',
          style: Theme.of(context).textTheme.titleMedium!.copyWith(
            fontWeight: FontWeight.w600,
            fontSize: 22.sp,
            color: bgdcolor,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: bgdcolor, size: 28.sp),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.settings, color: bgdcolor, size: 28.sp),
            onPressed: () {},
          ),
        ],
      ),
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        //Mise ne place du conteneur pour la photo de profile
        child: ListView(
          children: [
            Center(
              //conteneur photo
              child: Container(
                height: 120.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: vert,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(50.r),
                    bottomRight: Radius.circular(50.r),
                  ),
                ),
                // mise en place des modifications du conteneur de la photo
                // stack permet de superposer les elements
                child: Stack(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(bottom: 24.h),
                      child: Center(
                        child: GestureDetector(
                          onTap: choisirPhoto,
                          child: CircleAvatar(
                            radius: 55,
                            backgroundColor: Colors.grey.shade200,
                            backgroundImage:
                                avatarUrl != null
                                    ? NetworkImage(avatarUrl!)
                                    : null,
                            child:
                                isUploading
                                    ? const CircularProgressIndicator()
                                    : avatarUrl == null
                                    ? const Icon(
                                      Icons.camera_alt,
                                      size: 35,
                                      color: Colors.grey,
                                    )
                                    : null,
                          ),
                        ),
                      ),
                    ),
                    //Mise en place du modificateur de la photo
                    // selection de la photo
                    Positioned(
                      // la taille du et le deplacement de l'icone photo
                      bottom: 15.h,
                      right: 115.h,
                      // la taille du conteneur
                      child: Container(
                        height: 36.h,
                        width: 35.w,
                        // la decoration du conteneur
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: bgdcolor, width: 0),
                          color: vert,
                        ),
                        // mise en place de l'icone camera
                        // mise en place du bouton et l'icon camera
                        child: GestureDetector(
                          onTap: isUploading ? null : choisirPhoto,
                          // conteneur de la photo
                          child: Container(
                            height: 36.h,
                            width: 36.w,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(width: 2, color: bgdcolor),
                              color: vert,
                            ),
                            child: Icon(Icons.photo_camera, color: bgdcolor),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20.h),
            //Mise en place des infomations de l'utilisateur
            // les informations sont directement prit lors de l'inscription
            //nom
            buildTextField("Nom et prénom", nomController, false),
            // age
            buildTextField("Âge", ageController, false),
            // email
            buildTextField("Email", emailController, false),
            // telephone
            buildTextField("Téléphone", telephoneController, false),
            SizedBox(height: 20.h),
            //Mise en place des boutons annuler te enregistrer
            //conteneur
          ],
        ),
      ),
    );
  }
}

// ici la classe BuildTextField nous permets de transferer nos information d'inscription directement sur nos profils
//Mise en place des infomation relative a l'utilisateur.
Widget buildTextField(
  String labelText,
  TextEditingController controller,
  bool isPasswordTextField,
) {
  // mise en page du conteneur et des elements du profil
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
    child: TextField(
      autofocus: false,
      style: TextStyle(
        color: Colors.black,
        fontWeight: FontWeight.w500,
        fontSize: 18.sp,
      ),
      textAlign: TextAlign.center,
      controller: controller,
      readOnly: true,
      obscureText: isPasswordTextField,
      decoration: InputDecoration(
        focusedBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(50)),
          borderSide: BorderSide(color: Colors.black),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(50)),
        ),
        contentPadding: const EdgeInsets.only(bottom: 5),
        labelText: labelText,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        suffixIcon: isPasswordTextField ? const Icon(Icons.lock_outline) : null,
      ),
    ),
  );
}

import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mitis/views/components/styles/style.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter/services.dart';

class ProfilUtilisateur extends StatefulWidget {
  const ProfilUtilisateur({super.key});

  @override
  State<ProfilUtilisateur> createState() => _ProfilUtilisateurState();
}

class _ProfilUtilisateurState extends State<ProfilUtilisateur> {
  // ici c'est pour que les elements de l'inscription
  //soit directement dans notre profil apres enregistrement
  // ici on met deja en place les controleurs pour la suite
  final TextEditingController nomController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController telephoneController = TextEditingController();
  // Gestion de la modification des champs
  Set<String> champsEnEdition = {};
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
    // un ProfilUtilisateur est connecter et voir si tout fonction bien
    debugPrint('USER ID : ${user?.id}');
    debugPrint('SESSION : ${supabase.auth.currentSession != null}');
    debugPrint('TOKEN : ${supabase.auth.currentSession?.accessToken != null}');
    // fin du test

    if (user == null) {
      debugPrint('ProfilUtilisateur non connecté');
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
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5),
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppStyle.bgdProfil),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          toolbarHeight: 65.h,
          backgroundColor: Colors.transparent,
          elevation: 0,
          // Configuration de la barre de statut Android
          // ici c'est pour afficher la barre du systeme android
          systemOverlayStyle: const SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: Brightness.dark,
            statusBarBrightness: Brightness.light,
          ),
          // mise en place du texte profil et du style
          // modification
          title: Text(
            'Mon Profil',
            style: TextStyle(
              color: AppStyle.blackText,
              fontWeight: FontWeight.w600,
              fontSize: 22.sp,
            ),
          ),
          centerTitle: true, // Pour centrer le titre
          // mise place du bouton de retour avec mes modification du conteneur
          // bouton de retour
          // leading c'est que l'element se met automatiquement a droit du appbar
          leading: IconButton(
            // icone retour
            // conteneur du bouton
            icon: Container(
              height: 28.h,
              width: 34.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(13.r),
                boxShadow: [
                  BoxShadow(
                    color: AppStyle.greyText.withValues(alpha: 0.15),
                    blurRadius: 6,
                    offset: Offset(1, 1),
                  ),
                ],
                color: AppStyle.background,
              ),
              child: Padding(
                padding: EdgeInsets.only(left: 10.w),
                child: Icon(
                  Icons.arrow_back_ios,
                  color: AppStyle.blackText,
                  size: 20.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            onPressed: () => Navigator.pop(context),
          ),
          // mise en place du bouton de reglage
          // modification ajoute de couleur de taille
          actions: [
            IconButton(
              // icone reglage
              // conteneur du bouton
              icon: Container(
                height: 28.h,
                width: 34.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(13.r),
                  boxShadow: [
                    BoxShadow(
                      color: AppStyle.greyText.withValues(alpha: 0.15),
                      blurRadius: 6,
                      offset: Offset(1, 1),
                    ),
                  ],
                  color: AppStyle.background,
                ),
                child: Icon(
                  Icons.settings,
                  color: AppStyle.blackText,
                  size: 20.sp,
                ),
              ),
              onPressed: () {},
            ),
          ],
        ),

        // fin du appbar
        // debut du corps du code
        // GestureDectector c'est pour uen partie interractive
        // la partie devient cliquable
        body: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
          },
          //Mise en place du conteneur pour la photo de profile
          child: ListView(
            children: [
              Center(
                //conteneur photo
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(bottom: 26.h),
                      child: Center(
                        child: GestureDetector(
                          onTap: choisirPhoto,
                          // premiere ligne a l'interieur du cadre
                          // le background vert avec l'ombre
                          child: Container(
                            //epaisseur du degradé du premier cercle
                            padding: EdgeInsets.all(2.r),
                            // decoration du conteneur
                            decoration: BoxDecoration(
                              //mise en place du degradé
                              shape: BoxShape.circle,
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  AppStyle.degradeIconesAccents,
                                  AppStyle.fondDesIconesCartes,
                                  AppStyle.lightGrey,
                                ],
                              ),
                              // couleur de l'ombre
                              boxShadow: [
                                BoxShadow(
                                  color: AppStyle.fondDouxZoneSecondaire
                                      .withValues(alpha: 1),
                                  blurRadius: 8,
                                  offset: Offset(1, 3),
                                ),
                              ],
                            ),
                            // deuxiement ligne a l'interieur du cadre
                            // le background blanc
                            child: Container(
                              decoration: BoxDecoration(
                                border: Border.all(
                                  width: 3,
                                  color: AppStyle.background,
                                ),
                                borderRadius: BorderRadius.circular(100.r),
                              ),
                              child: CircleAvatar(
                                radius: 70,
                                backgroundColor: AppStyle.lightGrey,
                                backgroundImage:
                                    avatarUrl != null
                                        ? NetworkImage(avatarUrl!)
                                        : null,
                                child:
                                    isUploading
                                        ? const CircularProgressIndicator(
                                          color: AppStyle.degradeIconesAccents,
                                        )
                                        : avatarUrl == null
                                        ? const Icon(
                                          Icons.camera_alt,
                                          size: 30,
                                          color: AppStyle.boutonElementsActifs,
                                        )
                                        : null,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    // Mise en place du modificateur de la photo
                    // selection de la photo
                    Positioned(
                      // la taille du et le deplacement de l'icone photo
                      bottom: 27.h,
                      right: 90.h,
                      // la taille du conteneur
                      child: GestureDetector(
                        onTap: isUploading ? null : choisirPhoto,
                        // conteneur de la photo
                        // phone du circle et la couleur du circle
                        // la couleur a l'interieur du circle
                        child: Container(
                          height: 36.h,
                          width: 36.w,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              width: 3,
                              color: AppStyle.background,
                            ),
                            //couleur à l'interrieur
                            color: AppStyle.boutonElementsActifs,
                          ),
                          // modification de l'icone photo
                          // taille couleur
                          child: Icon(
                            Icons.camera_alt,
                            color: AppStyle.background,
                            size: 20.sp,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Mise en place des infomations de l'ProfilUtilisateur
              // les informations sont directement prit lors de l'inscription
              // les infoamtion de l'utilisateur sont directeur enregistrer sur supabase
              //==========================================================================
              // Nom et prenom de l'utilisateur
              buildTextField(
                "Nom et prénom",
                nomController,
                Icons.person_outline_rounded,
                champsEnEdition.contains('name'),
                () {
                  setState(() {
                    champsEnEdition.contains('name')
                        ? champsEnEdition.remove('name')
                        : champsEnEdition.add('name');
                  });
                },
                isLocked: false,
              ),
              // Age de l'utilisateur
              buildTextField(
                "Âge",
                ageController,
                Icons.calendar_month_outlined,
                champsEnEdition.contains('age'),
                () {
                  setState(() {
                    champsEnEdition.contains('age')
                        ? champsEnEdition.remove('age')
                        : champsEnEdition.add('age');
                  });
                },
                isLocked: false,
              ),
              // Email de l'utilisateur
              buildTextField(
                "Email",
                emailController,
                Icons.mail_outline,
                false,
                () {},
                isLocked: true,
              ),
              // Telephone de l'utilisateur
              buildTextField(
                "Téléphone",
                telephoneController,
                Icons.phone_outlined,
                champsEnEdition.contains('phone'),
                () {
                  setState(() {
                    champsEnEdition.contains('phone')
                        ? champsEnEdition.remove('phone')
                        : champsEnEdition.add('phone');
                  });
                },
                isLocked: false,
              ),
              SizedBox(height: 20.h),
              //Mise en place des boutons annuler te enregistrer
              //conteneur
            ],
          ),
        ),
      ),
    );
  }
}

// ======================================================================
// ici la classe BuildTextField nous permets de transferer nos information  //d'inscription directement sur nos profils
//Mise en place des infomation relative a l'ProfilUtilisateur.
Widget buildTextField(
  String labelText,
  TextEditingController controller,
  IconData leadingIcon,
  bool isEditing,
  VoidCallback onEdit, {
  bool isLocked = false,
}) {
  // mise en place du conteneur pour les elements
  return Container(
    // la marge des cartes
    margin: EdgeInsets.symmetric(horizontal: 10.w, vertical: 7.h),
    // le padding des cartes
    padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
    // le conteneur ou il y'a les cartes et les informations de l'utilisateur
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(15.r),
      boxShadow: [
        BoxShadow(
          color: AppStyle.lightGrey.withValues(alpha: 1),
          blurRadius: 5,
          offset: Offset(0, 1),
        ),
      ],
    ),
    // fin des conteneurs
    // debut de ligne ou il ya les informations
    child: Row(
      children: [
        // ICONE A GAUCHE
        // taille du conteneur des icones et couleur
        Container(
          height: 34.h,
          width: 40.w,
          decoration: BoxDecoration(
            color: AppStyle.fondDouxZoneSecondaire.withValues(alpha: 0.7),
            borderRadius: BorderRadius.circular(10.r),
          ),
          // icone couleur et taille de l'icone
          // tous les icones se modifie en meme temps
          child: Icon(
            leadingIcon,
            color: AppStyle.textesImportantIcones,
            size: 30.sp,
          ),
        ),
        // espacement entre les icones et le texte
        SizedBox(width: 25.w),
        // mise en place de des informations de l'utilisateur
        // modificateur de texte et couleur + taille
        // LABEL ET VALEUR
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                labelText,
                style: TextStyle(
                  color: AppStyle.greyText,
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              // deuxiement texte avec les information du patient
              TextField(
                controller: controller,
                readOnly: !isEditing, // pour editer les information
                autofocus: false,
                style: TextStyle(
                  color: AppStyle.blackText,
                  fontWeight: FontWeight.w700,
                  fontSize: 16.sp,
                ),
                // decoration de conteneur de la carte
                // les contour bordure et padding
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ],
          ),
        ),
        // espacement entre les icones et le texte
        SizedBox(width: 5.w),
        // BOUTON MODIFICATION
        // BOUTON MODIFICATION OU CADENAS
        if (isLocked)
          Padding(
            padding: EdgeInsets.only(right: 7.w),
            child: Icon(
              Icons.lock_outline_rounded,
              color: AppStyle.greyText.withValues(alpha: 0.7),
              size: 26.sp,
            ),
          )
        else
          IconButton(
            onPressed: onEdit,
            icon: Padding(
              padding: EdgeInsets.only(left: 8.h, top: 7.h),
              child: Icon(
                isEditing
                    ? Icons.check_circle_outline
                    : Icons.mode_edit_outline_outlined,
                color: AppStyle.greyText.withValues(alpha: 0.8),
                size: 26.sp,
              ),
            ),
          ),
      ],
    ),
  );
}

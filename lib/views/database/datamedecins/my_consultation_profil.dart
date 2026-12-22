import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitis/views/components/bot/my_bottom_contact.dart';
import 'package:mitis/views/components/styles/style.dart';
import 'package:mitis/views/database/datamedecins/list_medecin.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class MyConsultationProfil extends StatefulWidget {
  final Medecin medecin;
  const MyConsultationProfil({super.key, required this.medecin});

  @override
  State<MyConsultationProfil> createState() => _MyConsultationProfilState();
}

class _MyConsultationProfilState extends State<MyConsultationProfil> {
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  // mise en place pour lancer l'appeler directement
  // fonction pour appeler le medecin
  Future<void> appelerMedecin() async {
    String numero = widget.medecin.contact.trim();

    if (numero.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Le numéro de téléphone n'est pas disponible."),
        ),
      );
      return;
    }

    final Uri telephone = Uri(scheme: 'tel', path: numero);

    try {
      final bool ouvert = await launchUrl(
        telephone,
        mode: LaunchMode.externalApplication,
      );

      if (!ouvert && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Impossible d'ouvrir le composeur téléphonique."),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Erreur : $e")));
    }
  }

  // ICI ON VA JUSTE APPELER LES STRINGS DEJA DEFINIE DANS LA CLASS CATALOGUE POUR
  //AFFICHER LES INFORMATIONS DES MEDECINS
  @override
  Widget build(BuildContext context) {
    // mise en place du changement des couleurs en fonction
    // de l'etat de service du medecin
    final String statut = widget.medecin.statut.toLowerCase();

    final bool estEnConge =
        statut.contains('congé') || statut.contains('conge');

    final bool estEnService =
        statut.contains('service') || statut.contains('fonction');

    final Color couleurStatut =
        estEnConge
            ? Colors.red
            : estEnService
            ? AppStyle.textesImportantIcones
            : AppStyle.greyText;
    // debut du corps du code
    return Scaffold(
      backgroundColor: AppStyle.background,
      appBar: AppBar(
        title: Text(
          "Consultation online",
          style: Theme.of(context).textTheme.titleMedium!.copyWith(
            fontWeight: FontWeight.w600,
            fontSize: 20.sp,
            color: AppStyle.textesImportantIcones,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          // icone retour
          // conteneur du bouton
          icon: Container(
            height: 28.h,
            width: 34.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15.r),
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
                color: AppStyle.textesImportantIcones,
                size: 20.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        // mise en place de la couleur de fond
        backgroundColor: AppStyle.background,
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(5),
          child: Divider(
            height: 1,
            thickness: 2,
            color: AppStyle.degradeIconesAccents,
          ),
        ),
      ),
      // debut du code pour le coprs de lq page
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              // hauteur du conteneur ou se trouve l'image du docteur
              height: 180.h,
              width: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  fit: BoxFit.cover,
                  //image
                  image: AssetImage(AppStyle.backmedoc),
                ),
              ),
              child: Center(
                // conteneur de l'image
                child: Container(
                  height: 150.h,
                  width: 180.w,
                  // Contour circulaire de la photo
                  decoration: BoxDecoration(
                    // shape pour la forme des contours
                    shape: BoxShape.circle,
                    // la couleurs degrade
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        AppStyle.degradeIconesAccents,
                        AppStyle.fondDesIconesCartes,
                        AppStyle.fondDouxZoneSecondaire,
                      ],
                    ),
                    // epaiseurs des bordures
                    border: Border.all(
                      color: AppStyle.boutonElementsActifs.withValues(
                        alpha: 0.7,
                      ),
                      width: 1.5,
                    ),
                    //l'ombre du circle
                  ),
                  // Image du médecin
                  // Mise en place du circle et l'image
                  child: ClipOval(
                    child: PageView(
                      controller: _pageController,
                      physics: const NeverScrollableScrollPhysics(),
                      children: [
                        // transform.scale c'est pour deplacer l'image a l'interieur du conteneur
                        Transform.scale(
                          origin: Offset(0, -70), // horizontal-vertical
                          scale: 1.35,
                          child: Image.asset(
                            widget.medecin.image,
                            fit: BoxFit.contain,
                            width: double.infinity,
                            height: double.infinity,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            // Nom du medecin et information
            //Mise en page des informations sur les medecins
            Column(
              children: [
                Center(
                  child: Text(
                    //affichage du nom des medecins,
                    widget.medecin.name,
                    style: Theme.of(context).textTheme.titleLarge!.copyWith(
                      fontWeight: FontWeight.w800,
                      fontSize: 26.sp,
                      color: AppStyle.blackText,
                    ),
                  ),
                ),
                //espacement
                SizedBox(height: 5.h),
                // mise en place du row pour alligner l'icone et le texte
                Container(
                  width: 220.w,
                  height: 30.h,
                  decoration: BoxDecoration(
                    color: AppStyle.fondDesIconesCartes.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(100.r),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      FaIcon(
                        FontAwesomeIcons.stethoscope,
                        color: AppStyle.boutonElementsActifs,
                        size: 18.sp,
                      ),
                      SizedBox(width: 10.w),
                      Text(
                        'Medecin Generaliste',
                        style: Theme.of(context).textTheme.titleSmall!.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 14.sp,
                          color: AppStyle.boutonElementsActifs,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            //espacement
            SizedBox(height: 15.h),
            //Mise en page de la specialisation
            //Description des specialisations du medecin
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: Container(
                height: 70.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppStyle.background,
                  border: Border.all(width: 2, color: AppStyle.lightGrey),
                  boxShadow: [
                    BoxShadow(
                      color: AppStyle.lightGrey.withValues(alpha: 1),
                      blurRadius: 4,
                      offset: Offset(0, 3),
                    ),
                  ],
                  borderRadius: BorderRadius.circular(25.r),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  child: Row(
                    children: [
                      Container(
                        height: 42.h,
                        width: 50.w,
                        decoration: BoxDecoration(
                          color: AppStyle.fondDesIconesCartes.withValues(
                            alpha: 0.4,
                          ),
                          borderRadius: BorderRadius.circular(100.r),
                        ),
                        child: Icon(
                          Icons.medical_information_outlined,
                          size: 30.sp,
                          color: AppStyle.boutonElementsActifs,
                        ),
                      ),
                      SizedBox(width: 20.w),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Spécialité Médicale',
                            style: Theme.of(
                              context,
                            ).textTheme.bodyLarge!.copyWith(
                              fontWeight: FontWeight.w800,
                              fontSize: 20.sp,
                              color: AppStyle.blackText,
                            ),
                          ),
                          // profession du medecin
                          Text(
                            widget.medecin.description,
                            style: Theme.of(
                              context,
                            ).textTheme.bodyLarge!.copyWith(
                              fontWeight: FontWeight.w500,
                              fontSize: 18.sp,
                              color: AppStyle.greyText,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            //espacement
            SizedBox(height: 10.h),
            //Mise en page du lieu de travail
            //Description de lieu de travil du medecin
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: Container(
                height: 94.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppStyle.background,
                  border: Border.all(width: 2, color: AppStyle.lightGrey),
                  boxShadow: [
                    BoxShadow(
                      color: AppStyle.lightGrey.withValues(alpha: 1),
                      blurRadius: 4,
                      offset: Offset(0, 3),
                    ),
                  ],
                  borderRadius: BorderRadius.circular(25.r),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  child: Row(
                    children: [
                      Container(
                        height: 42.h,
                        width: 50.w,
                        decoration: BoxDecoration(
                          color: AppStyle.fondDesIconesCartes.withValues(
                            alpha: 0.4,
                          ),
                          borderRadius: BorderRadius.circular(100.r),
                        ),
                        child: Icon(
                          Icons.maps_home_work_outlined,
                          size: 30.sp,
                          color: AppStyle.boutonElementsActifs,
                        ),
                      ),
                      // espacement en ligne
                      SizedBox(width: 20.w),
                      Column(
                        //alignement texte au debut
                        crossAxisAlignment: CrossAxisAlignment.start,
                        // sur laxe central an milieu
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Lieu de fonction',
                            style: Theme.of(
                              context,
                            ).textTheme.bodyLarge!.copyWith(
                              fontWeight: FontWeight.w800,
                              fontSize: 20.sp,
                              color: AppStyle.blackText,
                            ),
                          ),
                          // profession du medecin
                          //infomation sur le medecin par rapport a son lieu de travail
                          Text(
                            widget.medecin.detailshomeswork,
                            style: Theme.of(
                              context,
                            ).textTheme.bodyLarge!.copyWith(
                              fontWeight: FontWeight.w500,
                              fontSize: 15.sp,
                              color: AppStyle.greyText,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // espacement
            SizedBox(height: 10.h),
            //Mise en page du prix pour la consultation
            //Description de la consultation avec et sans assurance
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: Container(
                height: 94.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppStyle.background,
                  border: Border.all(width: 2, color: AppStyle.lightGrey),
                  boxShadow: [
                    BoxShadow(
                      color: AppStyle.lightGrey.withValues(alpha: 1),
                      blurRadius: 4,
                      offset: Offset(0, 3),
                    ),
                  ],
                  borderRadius: BorderRadius.circular(25.r),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  child: Row(
                    children: [
                      Container(
                        height: 42.h,
                        width: 50.w,
                        decoration: BoxDecoration(
                          color: AppStyle.fondDesIconesCartes.withValues(
                            alpha: 0.4,
                          ),
                          borderRadius: BorderRadius.circular(100.r),
                        ),
                        child: Icon(
                          Icons.assignment_turned_in_outlined,
                          size: 30.sp,
                          color: AppStyle.boutonElementsActifs,
                        ),
                      ),
                      // espacement en ligne
                      SizedBox(width: 20.w),
                      Column(
                        //alignement texte au debut
                        crossAxisAlignment: CrossAxisAlignment.start,
                        // sur laxe central an milieu
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Consultation',
                            style: Theme.of(
                              context,
                            ).textTheme.bodyLarge!.copyWith(
                              fontWeight: FontWeight.w800,
                              fontSize: 20.sp,
                              color: AppStyle.blackText,
                            ),
                          ),
                          // prix des consultation
                          //infomation sur le prix de consultation
                          Text(
                            widget.medecin.consultation,
                            style: Theme.of(
                              context,
                            ).textTheme.bodyLarge!.copyWith(
                              fontWeight: FontWeight.w500,
                              fontSize: 14.sp,
                              color: AppStyle.greyText,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            //espacement
            SizedBox(height: 10.h),
            //Mise en page du prix pour la consultation
            //Description de la consultation avec et sans assurance
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: Container(
                height: 70.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppStyle.background,
                  border: Border.all(width: 2, color: AppStyle.lightGrey),
                  boxShadow: [
                    BoxShadow(
                      color: AppStyle.lightGrey.withValues(alpha: 1),
                      blurRadius: 4,
                      offset: Offset(0, 3),
                    ),
                  ],
                  borderRadius: BorderRadius.circular(25.r),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  child: Row(
                    children: [
                      Container(
                        height: 42.h,
                        width: 50.w,
                        decoration: BoxDecoration(
                          color: AppStyle.fondDesIconesCartes.withValues(
                            alpha: 0.4,
                          ),
                          borderRadius: BorderRadius.circular(100.r),
                        ),
                        child: Icon(
                          Icons.replay_rounded,
                          size: 30.sp,
                          color: AppStyle.boutonElementsActifs,
                        ),
                      ),
                      // espacement en ligne
                      SizedBox(width: 20.w),
                      Column(
                        //alignement texte au debut
                        crossAxisAlignment: CrossAxisAlignment.start,
                        // sur laxe central an milieu
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Statut',
                            style: Theme.of(
                              context,
                            ).textTheme.bodyLarge!.copyWith(
                              fontWeight: FontWeight.w800,
                              fontSize: 20.sp,
                              color: AppStyle.blackText,
                            ),
                          ),
                          // le statut du medecin
                          //infomation sur le statut du medecin
                          Text(
                            widget.medecin.statut,
                            style: Theme.of(
                              context,
                            ).textTheme.bodyLarge!.copyWith(
                              fontWeight: FontWeight.w800,
                              fontSize: 16.sp,
                              color: couleurStatut,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            //espacement
            SizedBox(height: 10.h),
          ],
        ),
      ),
      // mise en place du bouton fixe
      bottomNavigationBar: SafeArea(
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
          decoration: BoxDecoration(
            color: AppStyle.background,
            boxShadow: [
              BoxShadow(
                color: AppStyle.greyText.withValues(alpha: 0.12),
                blurRadius: 10,
                offset: const Offset(0, -3),
              ),
            ],
          ),
          child: MyBottomSpeak(text: 'Appeler', onTap: appelerMedecin),
        ),
      ),
    );
  }
}

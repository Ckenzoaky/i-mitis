import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitis/controllers/affiche_catalog_medicament.dart';
import 'package:mitis/controllers/ma_position.dart';
import 'package:mitis/controllers/user_mitis.dart';
import 'package:mitis/views/components/styles/size_config.dart';
import 'package:mitis/views/components/styles/style.dart';
import 'package:mitis/views/database/dataactualite/catalog_card.dart';
import 'package:mitis/views/database/dataactualite/demo_data.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? avatarUrl;

  Future<void> chargerPhotoProfil() async {
    final supabase = Supabase.instance.client;
    final user = supabase.auth.currentUser;

    if (user == null) return;

    try {
      final profil =
          await supabase
              .from('profils')
              .select('avatar_url')
              .eq('id', user.id)
              .maybeSingle();

      if (!mounted) return;

      setState(() {
        avatarUrl = profil?['avatar_url'] as String?;
      });
    } catch (e) {
      debugPrint('Erreur chargement avatar accueil : $e');
    }
  }

  @override
  void initState() {
    super.initState();
    chargerPhotoProfil();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    // mise place du corps de la page d'accueil avec un ListView
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppStyle.bgdMitis2),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        // Couleur de fond de la page d'accueil
        backgroundColor: Colors.transparent,
        // mise en place de l'appbar pour faire un espace entre le haut de l'écran et le début du corps de la page d'accueil
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(0.h),
          child: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            systemOverlayStyle: const SystemUiOverlayStyle(
              statusBarColor: Colors.transparent,
              statusBarIconBrightness: Brightness.dark,
              statusBarBrightness: Brightness.light,
            ),
          ),
        ),
        // mise en place du corps de la page d'accueil avec un ListView pour faire défiler les éléments
        body: ListView(
          children: [
            // Mise en place de la colonne ou on va mettre le logo, la localisation et de l'utilisateur
            Column(
              children: [
                // espace entre le haut de l'écran et le début du corps de la page d'accueil
                SizedBox(height: 10.h),
                //logo slogan et utilisateur
                Column(
                  children: [
                    Column(
                      children: [
                        UserMitis(
                          avatarUrl: avatarUrl,
                          onProfileTap: () async {
                            await Navigator.pushNamed(
                              context,
                              '/ProfilUtilisateur',
                            );

                            // Actualiser la photo lorsque l'utilisateur revient du profil
                            chargerPhotoProfil();
                          },
                        ),
                      ],
                    ),
                  ],
                ),
                // Espacement
                SizedBox(height: 10.h),
                // Information sur l'emplacement de l'utilisateur
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 5.w),
                  child: UserInfo(),
                ),
              ],
            ),
            // le widget recherche
            //appel de la classe recherche ici
            //mise en place de la barre de recherche et les details
            //Column(children: const [SearchMedical()]),
            //Mise en place de la classe service
            //Affichage de service et les svg en ligne
            // DESACTIVATION DE LA CLASSE SERVICES POUR LE MOMENT CAR ON N'A PAS ENCORE LES SVG POUR LES SERVICES
            SizedBox(height: 10.h),
            //Le meilleur services medical
            //Mise en place de la classe AfficheCatalogue pour afficher les medicaments populaires
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 5.w),
              child: Column(
                children: [
                  Column(children: [AfficheCatalogue()]),
                ],
              ),
            ),
            SizedBox(height: 10.h),
            //TEXTE ACTUALITE
            Row(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 7.w),
                  child: Container(
                    height: 8.h,
                    width: 20.w,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        colors: [
                          AppStyle.textesImportantIcones,
                          AppStyle.degradeIconesAccents,
                          AppStyle.fondDesIconesCartes,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(50.r),
                    ),
                  ),
                ),
                SizedBox(width: 5),
                Text(
                  "Medicaments populaires",
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 14.sp,
                    color: AppStyle.blackText,
                  ),
                ),
                SizedBox(width: 30.w),
                GestureDetector(
                  onTap: () {
                    // Action to perform when "Voir tout" is tapped
                  },
                  // Mise en place du texte "Voir tout" et de l'icône de flèche pour accéder à tous les medicaments populaires
                  child: Row(
                    children: [
                      Text(
                        "Voir tout",
                        style: Theme.of(
                          context,
                        ).textTheme.titleMedium!.copyWith(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w700,
                          color: AppStyle.textesImportantIcones,
                        ),
                      ),
                      // espace entre le texte "Voir tout" et l'icône de flèche
                      SizedBox(width: 5.w),
                      Icon(
                        Icons.arrow_forward_ios,
                        size: 16.sp,
                        fontWeight: FontWeight.w900,
                        color: AppStyle.textesImportantIcones,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            //Espace entre le titre "Medicaments populaires" et les cartes des medicaments populaires
            SizedBox(height: 15.h),
            // DEBUT DU FIL DE L'ACTUALITE A FAIRE AVEC UN API
            // mise en place de la liste des medicaments les plus utilse
            // mise en place des medicaments les plus populaires avec un GridView.builder pour afficher les medicaments les plus populaires dans une grille
            // mise en place de la grille avec un GridView.builder pour afficher les medicaments les plus populaires dans une grille avec deux colonnes et un espacement de 10 entre les colonnes
            //SizedBox(height: SizeConfig.blockSizeVertical! * 0),
            GridView.builder(
              padding: EdgeInsets.symmetric(horizontal: 5.w),
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 8.w,
                mainAxisSpacing: 10.h,
                childAspectRatio: 0.68.w,
              ),
              // APPELLE DE LA CLASS CATALOGCARD POUR AFFICHER LES ELEMENTS DANS LA GRILLE
              // POUR MODIFIER LES ELEMENTS DANS LA GRILLE, ON VA CHANGER LES PARAMETRES DANS DEMO_DATA, CATALOG_CARD ET MENU_ITEM
              itemCount: demoData1.length,
              itemBuilder:
                  (context, index) =>
                      CatalogSante(catalogItem: demoData1[index]),
            ),
            SizedBox(height: 10.h),
          ],
        ),
      ),
    );
  }
}

/*
// CREATION DE LA CLASSE SERVICES. DEBUT DU CODE
class Services extends StatelessWidget {
  const Services({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      //Mise en place du texte et du conteneur Services
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Services',
            style: Theme.of(
              context,
            ).textTheme.titleLarge!.copyWith(fontWeight: FontWeight.w700),
          ),
          SizedBox(height: 10.h),
          //Mise en place de la liste des services
          //Mise en place de la map pour faire appel directement a la classe data.services
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children:
                servicesList
                    .map(
                      (e) => Column(
                        children: [
                          CupertinoButton(
                            padding: EdgeInsets.zero,
                            child: Container(
                              decoration: BoxDecoration(
                                color: e.color,
                                borderRadius: BorderRadius.circular(20.0.r),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.shade500,
                                    blurRadius: 3,
                                    offset: Offset(1, 3),
                                  ),
                                ],
                              ),
                              width: SizeConfig.blockSizeHorizontal! * 20.w,
                              height: SizeConfig.blockSizeVertical! * 7.h,
                              child: Column(
                                children: [
                                  Center(
                                    child: SvgPicture.asset(
                                      e.image,
                                      height: 50.h,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            onPressed: () {},
                          ),
                          SizedBox(height: 2.h),
                          Column(
                            children: [
                              Center(
                                child: Text(
                                  e.name,
                                  style: Theme.of(
                                    context,
                                  ).textTheme.titleSmall!.copyWith(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    )
                    .toList(),
          ),
        ],
      ),
    );
  }
}
*/

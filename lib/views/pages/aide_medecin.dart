import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitis/views/components/styles/style.dart';
import 'package:mitis/views/database/datamedecins/catalog_card.dart';
import 'package:mitis/views/database/datamedecins/demo_data.dart';
import 'package:mitis/views/database/datamedecins/menu_item_model.dart';

class AideMedecin extends StatefulWidget {
  const AideMedecin({super.key});

  @override
  State<AideMedecin> createState() => _AideMedecinState();
}

class _AideMedecinState extends State<AideMedecin>
        // mise en place provider pour afficher une tabsbarr dynamique
        // mise en place du tabcontroller
        with
        SingleTickerProviderStateMixin {
  late TabController _tabController;
  // mise en place du string pour pouvoir rendre la barre de navigation manipulable
  String searchText = "";
  // mise en place du widget TextEditingController pour activer la recherche et controler la barre de recherche
  final TextEditingController _searchController = TextEditingController();
  // mise en place des couleurs
  // couleur utiliser comme couleur principale
  static const Color vert = Color.fromRGBO(118, 170, 70, 1.0);
  //couleur à l'interrieure des cartes
  static const Color colorcarte = Color.fromARGB(137, 229, 242, 222);

  // Liste des specialisation des medecins
  // mise en place de la liste des specialisations des medecins selon la categorie pour le filtre
  final List<String> categories = [
    "Tous",
    "Generaliste",
    "Pediatre",
    "Dentiste",
    "Ophtamologue",
    "Gynecologue",
    "Chirulogie",
  ];
  // mise en place de la fonction void initState pour mettre a jour la page des nouveaux changement.
  @override
  void initState() {
    super.initState();
    //ici on affiche le nombre d'onglets en fonction des specialités des medecins
    // mise en place du TabController
    _tabController = TabController(length: categories.length, vsync: this);

    _tabController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // mise en place du filtre des specialités des medecins en fonction des items
  // ici on demande au code d'afficher les medecins selon la specialité
  // ici on demande au code de faire la recherche selon la specialites des medecins
  List<MenuItemModel> get filteredItems {
    final selectedcategorie = categories[_tabController.index];

    return demoData2.where((item) {
      final matchCategorie =
          selectedcategorie == "Tous" ||
          // ici c'est en tolowerCase; c'est quil faut ecrire en minuscule
          // ici c'est pour les categories
          item.categorie.toLowerCase() == selectedcategorie.toLowerCase();
      // ici c'est pour les recherches directement mais on doit ecrire en minuscule
      final matchSearch = item.localisation.toLowerCase().contains(
        searchText.toLowerCase(),
      );
      // le resultat; soit c'est une categorie trouver ou c'est une recherche trouver
      return matchCategorie && matchSearch;
    }).toList();
  }

  // debut du code pour les medecins
  @override
  Widget build(BuildContext context) {
    return Container(
      // mise en place du conteneur et du background de la page
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppStyle.bgdMitis2),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        //barre de navigation AppBarr mise en place
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Colors.transparent,
          elevation: 0,
          // Configuration de la barre de statut Android
          // ici c'est pour afficher la barre du systeme android
          systemOverlayStyle: const SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: Brightness.dark,
            statusBarBrightness: Brightness.light,
          ),
          // augmenter la hauter de la appbar
          toolbarHeight: 135.h,
          // mise en place des titres de la page dans la appbar
          title: Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Column(
              children: [
                Text(
                  "Demande d'aide en ligne",
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    fontSize: 24.sp,
                    color: AppStyle.titrePrincipalElements,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 1.h),
                Text(
                  'Medecins disponible',
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(
                    fontSize: 15.sp,
                    color: AppStyle.greyText,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                // espacement
                SizedBox(height: 15.h),
                // espacement
                // mise en place de la barre de recherche et de son conteneur
                Container(
                  // taille du conteneur
                  height: 46.h,
                  //positionnement du texte dans la barre
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  // decoration du conteneur de la barre de recherche
                  decoration: BoxDecoration(
                    // couleur de la barre de recherche
                    color: AppStyle.fondDouxZoneSecondaire.withValues(
                      alpha: 0.6,
                    ),
                    borderRadius: BorderRadius.circular(25.r),
                  ),
                  // mise en place du texte field
                  child: Container(
                    padding: EdgeInsets.only(bottom: 11.h),
                    // espacement du texte à l'interieur de la barre
                    child: Padding(
                      padding: const EdgeInsets.only(top: 5),
                      child: TextField(
                        cursorColor: AppStyle.boutonElementsActifs,
                        // controller pour rendre la barre cliquage et dynamique,
                        controller: _searchController,
                        autofocus: false,
                        onChanged: (value) {
                          setState(() {
                            searchText = value;
                          });
                        },
                        style: Theme.of(context).textTheme.bodySmall!.copyWith(
                          fontSize: 15.sp,
                          color: AppStyle.blackText,
                          fontWeight: FontWeight.w500,
                        ),
                        // mise en place du l'icone recherche
                        decoration: InputDecoration(
                          prefixIcon: Padding(
                            padding: const EdgeInsets.only(top: 4, left: 10),
                            child: Icon(
                              Icons.search_sharp,
                              color: AppStyle.textesImportantIcones,
                              size: 34.sp,
                            ),
                          ),
                          prefixIconConstraints: BoxConstraints(
                            minWidth: 30.w,
                            minHeight: 35.h,
                          ),
                          // texte à l'interieur de la barre de recherche
                          hintText: "Vous avez besoins d'aide...",
                          hintStyle: Theme.of(
                            context,
                          ).textTheme.bodySmall!.copyWith(
                            fontSize: 15.sp,
                            color: AppStyle.greyText.withValues(alpha: 0.7),
                            fontWeight: FontWeight.w500,
                          ),
                          // pour afficher la croix de supression de la recherche
                          // mise en place de supression
                          border: InputBorder.none,
                          suffixIcon:
                              searchText.isNotEmpty
                                  ? IconButton(
                                    icon: const Icon(Icons.close),
                                    onPressed: () {
                                      setState(() {
                                        searchText = "";
                                        // supression de la recherche
                                        _searchController.clear();
                                      });
                                    },
                                  )
                                  : null,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          //Debut du tabBarr pour afficher les differents onglets
          bottom: TabBar(
            padding: EdgeInsets.only(left: 20),
            // controller pour naviger dynamiquement sur les onglets
            controller: _tabController,
            labelStyle: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w500),
            // ligne de separation entre la grille et la tabbarre
            dividerColor: AppStyle.greyText.withValues(alpha: 0.3),
            // pour permettre de scroller vers la gauche ou la droite
            isScrollable: true,
            //le debut de l'indicateur
            tabAlignment: TabAlignment.start,
            //couleur pour l'indicateur
            indicatorColor: AppStyle.textesImportantIcones,
            // taille de l'indicateur
            indicatorWeight: 5.sp,
            labelColor: AppStyle.textesImportantIcones,
            // couleur pour les onglets non selectionné
            unselectedLabelColor: AppStyle.greyText.withValues(alpha: 0.8),
            tabs: categories.map((cat) => Tab(text: cat)).toList(),
          ),
        ),
        //CORPS DE CODE AVEC LE WIDGET GRIDVIEW POUR AFFICHER LES ELEMENTS DANS UNE GRILLE
        body:
            filteredItems.isEmpty
                ? Center(
                  // affichage du message lorsqu'on ne trouve rien
                  child: Text(
                    "Aucune correspondence,\nRessayez en ecrivant en minuscule \nMerci...",
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      fontSize: 16.sp,
                      color: Colors.grey.shade600,
                    ),
                  ),
                )
                : Padding(
                  padding: EdgeInsets.only(top: 2.h, bottom: 5.h),
                  child: GridView(
                    //MISE EN PLACE DE LA GRILLE ET DES ELEMENTS
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 5.h,
                    ),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 15.w,
                      mainAxisSpacing: 15.h,
                      childAspectRatio: 0.58,
                    ),
                    // APPELLE DE LA CLASS CATALOGCARD POUR AFFICHER LES ELEMENTS DANS LA GRILLE
                    // POUR MODIFIER LES ELEMENTS DANS LA GRILLE, ON VA CHANGER LES PARAMETRES DANS DEMO_DATA 2, CATALOG_HOME ET MENU_ITEM
                    children:
                        filteredItems
                            .map((item) => CatalogHome(catalogItem: item))
                            .toList(),
                  ),
                ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitis/views/components/styles/style.dart';
import 'package:mitis/views/database/datamedicament/catalog_card.dart';
import 'package:mitis/views/database/datamedicament/demo_data.dart';
import 'package:mitis/views/database/datamedicament/menu_item_model.dart';

class MedicamentAssurance extends StatefulWidget {
  const MedicamentAssurance({super.key});

  @override
  State<MedicamentAssurance> createState() => _MedicamentAssuranceState();
}

class _MedicamentAssuranceState extends State<MedicamentAssurance>
        // mise en place provider pour afficher une tabsbarr dynamique
        // mise en place du tabcontroller
        with
        SingleTickerProviderStateMixin {
  late TabController _tabController;
  // mise en place du string pour pouvoir rendre la barre de navigation manipulable
  String searchText = "";
  // mise en place du widget TextEditingController pour activer la recherche et controler la barre de recherche
  final TextEditingController _searchController = TextEditingController();
  // Liste des categories des produits
  // mise en place de la liste des produits du selon la categorie pour le filtre
  final List<String> categories = [
    "Tous",
    "Cnamgs",
    "Ascoma",
    "Suno assurance",
    "Inamie",
    "Sans",
  ];
  // mise en place de la fonction void initState pour mettre a jour la page des nouveaux changement.
  @override
  void initState() {
    super.initState();
    //ici on affiche le nombre d'onglets en fonction des categories des produits
    // mise en place du TabController
    _tabController = TabController(length: categories.length, vsync: this);

    _tabController.addListener(() {
      setState(() {});
    });
  }

@override
void dispose() {
  _tabController.dispose();
  _searchController.dispose();
  super.dispose();
}

  // mise en place du filtre des categories des produits en fonction des items
  // ici on demande au code d'afficher les produits selon la categorie
  // ici on demande au code de faire la recherche selon la description du produit
List<MenuItemModelsss> get filteredItems {
  final selectedCategorie = categories[_tabController.index];
  final recherche = searchText.trim().toLowerCase();

  return demoData.where((item) {
    // Filtrage par assurance
    final matchCategorie =
        selectedCategorie == "Tous" ||
        item.categorie.toLowerCase() == selectedCategorie.toLowerCase();

    // Recherche par médicament, pharmacie ou adresse
    final matchSearch =
        recherche.isEmpty ||
        item.medicament.toLowerCase().contains(recherche) ||
        item.pharmacie.toLowerCase().contains(recherche) ||
        item.localisation.toLowerCase().contains(recherche);

    return matchCategorie && matchSearch;
  }).toList();
}
// Suggestions de médicaments pendant la saisie
List<String> get suggestionsMedicaments {
  final recherche = searchText.trim().toLowerCase();

  if (recherche.isEmpty) return [];

  return demoData
      .map((item) => item.medicament)
      .toSet()
      .where((nom) {
        return nom.toLowerCase().contains(recherche) &&
            nom.toLowerCase() != recherche;
      })
      .take(5)
      .toList();
}

// Nombre de pharmacies qui proposent un médicament
int nombrePharmacies(String medicament) {
  return demoData
      .where(
        (item) =>
            item.medicament.toLowerCase() ==
            medicament.toLowerCase(),
      )
      .map((item) => item.pharmacie)
      .toSet()
      .length;
}

// Sélectionner une suggestion
void selectionnerMedicament(String medicament) {
  setState(() {
    searchText = medicament;
    _searchController.text = medicament;
  });

  FocusScope.of(context).unfocus();
}

  // debut du code pour les medicament
  @override
  Widget build(BuildContext context) {
    return Container(
      // mise en place du conteneur et du background de la page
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
          // c'est pour eviter que la fleche de retour ne s'affiche
          toolbarHeight: 135.h,
          // mise en place du conteneur pour la barre de recherche
          // mise en place conteneur et modification du decor
          title: Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Column(
              children: [
                Text(
                  'Mon Médicament',
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    fontSize: 24.sp,
                    color: AppStyle.titrePrincipalElements,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 1.h),
                Text(
                  'Avec prise en charge',
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(
                    fontSize: 15.sp,
                    color: AppStyle.greyText,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                // espacement
                SizedBox(height: 15.h),
                // espacement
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
                          hintText: "Vous cherchez un médicament...",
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
body: Column(
  children: [
    // =====================================
    // SUGGESTIONS AUTOMATIQUES
    // =====================================
    if (suggestionsMedicaments.isNotEmpty)
      Container(
        margin: EdgeInsets.only(
          left: 15.w,
          right: 15.w,
          top: 8.h,
        ),
        decoration: BoxDecoration(
          color: AppStyle.white,
          borderRadius: BorderRadius.circular(15.r),
          border: Border.all(
            color: AppStyle.lightGrey.withValues(alpha: 0.3),
          ),
          boxShadow: [
            BoxShadow(
              color: AppStyle.greyText.withValues(alpha: 0.08),
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: suggestionsMedicaments.map((medicament) {
            return ListTile(
              dense: true,
              leading: Icon(
                Icons.medication_outlined,
                color: AppStyle.degradeIconesAccents,
              ),
              title: Text(
                medicament,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: AppStyle.blackText,
                ),
              ),
              subtitle: Text(
                '${nombrePharmacies(medicament)} pharmacies référencées',
                style: TextStyle(
                  fontSize: 11.sp,
                  color: AppStyle.greyText,
                ),
              ),
              trailing: Icon(
                Icons.north_west,
                size: 18.sp,
                color: AppStyle.greyText,
              ),
              onTap: () {
                selectionnerMedicament(medicament);
              },
            );
          }).toList(),
        ),
      ),

    // =====================================
    // RÉSULTATS DES MÉDICAMENTS
    // =====================================
    Expanded(
      child: filteredItems.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.medication_outlined,
                    size: 45.sp,
                    color: AppStyle.greyText.withValues(alpha: 0.5),
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    "Aucun médicament trouvé",
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w600,
                      color: AppStyle.greyText,
                    ),
                  ),
                  SizedBox(height: 5.h),
                  Text(
                    "Essayez un autre nom de médicament.",
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: AppStyle.greyText,
                    ),
                  ),
                ],
              ),
            )
          : Padding(
              padding: EdgeInsets.only(
                top: 10.h,
                bottom: 5.h,
              ),
              child: GridView(
                padding: EdgeInsets.only(
                  left: 10.w,
                  right: 10.w,
                  top: 5.h,
                  bottom: 80.h,
                ),
                gridDelegate:
                    SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 1,
                  crossAxisSpacing: 15.w,
                  mainAxisSpacing: 15.h,
                  childAspectRatio: 0.87.w,
                ),
                children: filteredItems
                    .map(
                      (item) => CatalogCard(
                        catalogItem: item,
                      ),
                    )
                    .toList(),
              ),
            ),
    ),
  ],
),
      ),
    );
  }
}

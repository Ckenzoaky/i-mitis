import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mitis/views/components/bot/my_elevated_button.dart';
import 'package:mitis/views/components/styles/size_config.dart';
import 'package:mitis/views/database/datamedocs/catalog_card.dart';
import 'package:mitis/views/database/datamedocs/demo_data.dart';
import 'package:mitis/views/database/datasearch/search_services.dart';

const maincolor = Color.fromRGBO(63, 121, 88, 1.0);
const bgdcolor = Color(0xffFFFFFF);
const columuncolor = Color.fromRGBO(255, 255, 255, 1.0);

class Search extends StatefulWidget {
  const Search({super.key});

  @override
  State<Search> createState() => _SearchState();
}

class _SearchState extends State<Search> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F6F9),
      /*appBar: PreferredSize(
        preferredSize: Size.fromHeight(30.h),
        child: Container(color: Color(0xff107838)),
      ),*/
      body: ListView(
        children: [
          // DEBUT DE LA BARRE DE CHERCHERE MIS EN PLACE DU CONTAINER DANS LE BODY
          //PADDING DU CONTENEUR DU BOUTON DE REGION
          Padding(
            padding: EdgeInsets.fromLTRB(25, 0, 25, 0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(height: 15.h),
                // MISE EN PLACE DU BOUTON DE RECHERCHER REGION
                Column(
                  children: [
                    MyElevatedButton(
                      text: 'Selection ta region',
                      onTap:
                          () => Navigator.pushNamed(context, '/SearchRegion'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // DEBUT DE LA BARRE DE CHERCHERE MIS EN PLACE DU CONTAINER DANS LE BODY
          Container(
            padding: EdgeInsets.only(top: 15),
            // DEBUT DE LA MISE EN PLACE DE LA BARRE DE CHERCHE LET'S GO
          ),
          SizedBox(height: 30.h),
          Row(
            children: [
              Container(
                padding: EdgeInsets.only(left: 15.w),
                child: Text(
                  "Pharmacies \nProche de vous",
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 20.sp,
                  ),
                ),
              ),
              SizedBox(width: 120.w),
              Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: maincolor, width: 3.w),
                  ),
                ),
                child: Text(
                  "Voir tout",
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: 14.sp,
                    color: maincolor,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 15.h),
          //Appel de la classe SearchAervice
          //Column(children: [SearchServices()]),
          //Column(children: [Medicamentproche()]),
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 1,
              mainAxisSpacing: 5.h,
              childAspectRatio: 1.9.h,
            ),
            // APPELLE DE LA CLASS CATALOGCARD POUR AFFICHER LES ELEMENTS DANS LA GRILLE
            // POUR MODIFIER LES ELEMENTS DANS LA GRILLE, ON VA CHANGER LES PARAMETRES DANS DEMO_DATA, CATALOG_CARD ET MENU_ITEM
            itemCount: demoData3.length,
            itemBuilder:
                (context, index) => CatalogMedoc(catalogItem: demoData3[index]),
          ),
          //DEBUT DE LA LISTE DES MEDICAMENTS DANS LES PHARMACIES
          //MISE EN PLACE DU CONTAINER DANS POUR LA NOTATION DES MEDICAMENTS
          Container(
            padding: EdgeInsets.fromLTRB(20, 15, 20, 20),
            margin: EdgeInsets.fromLTRB(10, 25, 10, 0),
            decoration: BoxDecoration(
              color: columuncolor,
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(
                color: Color.fromRGBO(202, 202, 202, 1.0),
                width: 1.w,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade400,
                  blurRadius: 5,
                  offset: Offset(1, 4),
                ),
              ],
            ),
            //LISTES DES PHARMACIES AVEC LES DETALLES DES MEDICAMENTS
            //P
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "PHARMACIE BOUNDAMA",
                      style: Theme.of(context).textTheme.titleLarge!.copyWith(
                        fontWeight: FontWeight.w800,
                        fontSize: 18.sp,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10.h),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      "Doliprane 1000 MG / Pour Aldulte",
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        fontWeight: FontWeight.w800,
                        fontSize: 16.sp,
                      ),
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      "Prix : en cours de developement",
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 16.sp,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      "Pris en charge par : la CNAMGS et AXA",
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 16.sp,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      "Forma : En comprime et Effervesant",
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 16.sp,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          //DEUXIEMENT PHARMACIE
          Container(
            padding: EdgeInsets.fromLTRB(20, 10, 20, 15),
            margin: EdgeInsets.fromLTRB(10, 5, 10, 0),
            decoration: BoxDecoration(
              color: columuncolor,
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(
                color: Color.fromRGBO(202, 202, 202, 1.0),
                width: 1.w,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade400,
                  blurRadius: 5,
                  offset: Offset(1, 4),
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "PHARMACIE BANGOMBE",
                      style: Theme.of(context).textTheme.titleLarge!.copyWith(
                        fontWeight: FontWeight.w800,
                        fontSize: 18.sp,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10.h),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      "Doliprane 1000 MG / Pour Aldulte",
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        fontWeight: FontWeight.w800,
                        fontSize: 16.sp,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      "Prix : en cours de developement",
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 16.sp,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      "Pris en charge par : en cours de...",
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 16.sp,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      "Forma :En comprime et Effervesant",
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 16.sp,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          //TROISIEME PHARMACIE
          Container(
            padding: EdgeInsets.fromLTRB(20, 10, 20, 15),
            margin: EdgeInsets.fromLTRB(10, 5, 10, 0),
            decoration: BoxDecoration(
              color: columuncolor,
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(
                color: Color.fromRGBO(202, 202, 202, 1.0),
                width: 1.w,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade400,
                  blurRadius: 5,
                  offset: Offset(1, 4),
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "PHARMACIE SAINTE MARIE",
                      style: Theme.of(context).textTheme.titleLarge!.copyWith(
                        fontWeight: FontWeight.w800,
                        fontSize: 18.sp,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10.h),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      "Doliprane 1000 MG / Pour Aldulte",
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        fontWeight: FontWeight.w800,
                        fontSize: 16.sp,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      "Prix : en cours de developement",
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 16.sp,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      "Pris en charge par : la CNAMGS",
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 16.sp,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      "Forma :En comprime et Effervesant",
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 16.sp,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          //FIN DE LA LISTE DES PHARMACIE MISTIS MANUELLEMENT
        ],
      ),
    );
  }
}

//LES PARAMETRES DE LA RECHERCHE AUTOMATIQUE
class CustomSearch extends SearchDelegate {
  List<String> allData = [
    'Ibuprofene',
    'Paracetamol',
    'Aspirine',
    'Doliprane',
    'Dafalgan',
    'Nurofen',
    'Fervex',
    'Rhinofebral',
    'Diaretyl',
    'Diastrolibe',
    'Verzol',
    'Quinine',
    'Coartem',
    'Riamet',
    'Primaquine',
    'Aspirine',
    'Advil',
    'Amoxil',
    'Dackin',
    'Alcool',
    'Betadine',
  ];

  //POUR EFFACER LES RECHERCHES
  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = '';
        },
      ),
    ];
  }

  //POUR AFFICHER LA FLECHE DE RETOUR
  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () {
        close(context, null);
      },
    );
  }

  //POUR AFFICHER LES SUGGESTIONS

  @override
  Widget buildSuggestions(BuildContext context) {
    List<String> matchQuery = [];
    for (var item in allData) {
      if (item.toLowerCase().contains(query.toLowerCase())) {
        matchQuery.add(item);
      }
    }
    return ListView.builder(
      itemCount: matchQuery.length,
      itemBuilder: (context, index) {
        var result = matchQuery[index];
        return ListTile(title: Text(result));
      },
    );
  }

  // POUR AFFICHER LES RESULTATS
  @override
  Widget buildResults(BuildContext context) {
    List<String> matchQuery = [];
    for (var item in allData) {
      if (item.toLowerCase().contains(query.toLowerCase())) {
        matchQuery.add(item);
      }
    }
    return ListView.builder(
      itemCount: matchQuery.length,
      itemBuilder: (context, index) {
        var result = matchQuery[index];
        return ListTile(title: Text(result));
      },
    );
  }
}

//Class Search Service pour afficher la ligne des services disponible dans la section recherche.
class SearchServices extends StatelessWidget {
  const SearchServices({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      //Mise en place du texte et du conteneur SearchServices
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Medicaments',
            style: Theme.of(
              context,
            ).textTheme.titleLarge!.copyWith(fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 10.h),
          //Mise en place de la liste des SearchServices
          //Mise en place de la map pour faire appel directement a la classe data.SearchServices
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children:
                searchservicesList
                    .map(
                      (e) => Column(
                        children: [
                          CupertinoButton(
                            padding: EdgeInsets.zero,
                            child: Container(
                              decoration: BoxDecoration(
                                color: e.color,
                                borderRadius: BorderRadius.circular(10.0.r),
                                border: Border.all(
                                  color: Color.fromRGBO(255, 255, 255, 1.0),
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.shade400,
                                    blurRadius: 5,
                                    offset: Offset(1, 4),
                                  ),
                                ],
                              ),
                              width: SizeConfig.blockSizeHorizontal! * 17.w,
                              height: SizeConfig.blockSizeVertical! * 6.h,
                              child: Center(
                                child: SvgPicture.asset(e.image, height: 47.h),
                              ),
                            ),
                            onPressed: () {},
                          ),
                          SizedBox(height: 5.h),
                          Column(
                            children: [
                              Center(
                                child: Text(
                                  e.name,
                                  style: Theme.of(
                                    context,
                                  ).textTheme.titleSmall!.copyWith(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w800,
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

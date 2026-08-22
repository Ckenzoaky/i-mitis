import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mitis/controllers/barre_search_pharmcies.dart';
import 'package:mitis/views/components/bot/my_elevated_button.dart';
import 'package:mitis/views/components/styles/size_config.dart';
import 'package:mitis/views/database/datapharmacie/catalog_card.dart';
import 'package:mitis/views/database/datapharmacie/demo_data.dart';
import 'package:mitis/views/database/datapharmacies/pharmacy_services_data.dart';

const maincolor = Color.fromRGBO(63, 121, 88, 1.0);
const bgdcolor = Color(0xffFFFFFF);
const columuncolor = Color.fromRGBO(255, 255, 255, 1.0);

class SearchParmacies extends StatefulWidget {
  const SearchParmacies({super.key});

  @override
  State<SearchParmacies> createState() => _SearchParmaciesState();
}

class _SearchParmaciesState extends State<SearchParmacies> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /*appBar: PreferredSize(
        preferredSize: Size.fromHeight(30.h),
        child: Container(color: Color(0xff107838)),
      ),*/
      backgroundColor: Color(0xFFF5F6F9),
      body: ListView(
        children: [
          Column(
            //IMAGE
            children: [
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
                          text: 'Pharmacies',
                          onTap:
                              () => Navigator.pushNamed(context, '/Pharmacy'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          // DEBUT DE LA BARRE DE CHERCHERE MITIS EN PLACE DU CONTAINER DANS LE BODY
          Container(
            padding: EdgeInsets.only(top: 15),
            child: Column(children: [SerachPharmacies()]),
          ),
          // MARGE DE SEPARATION EN LA ZONE DE RECHECHE ET LES PHARMACIES
          //DEBUT DU CONTENEUR POUR LES SERVICES DE LA PHARMACIE
          //LISTE DES SERVICES EN PHARMACIE
          // Column(children: [PharmacyServices()]),
          SizedBox(height: 30.h),
          //Pharmcie proche de vous.
          Row(
            children: [
              Container(
                padding: EdgeInsets.only(left: 15.w),
                child: Text(
                  'Localiser \nvotre Pharmacie',
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 20.sp,
                  ),
                ),
              ),
              SizedBox(width: 110.w),
              Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: maincolor, width: 3.w),
                  ),
                ),
                child: SvgPicture.asset(
                  "assets/icons/location-svgrepo-com.svg",
                  width: 60.w,
                  //height: 60.h,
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
            itemCount: demoData4.length,
            itemBuilder:
                (context, index) =>
                    CatalogLocalisation(catalogItem: demoData4[index]),
          ),
          //DEBUT DE LA LISTE DES PHAMARCIES SUR NOTRE LOCALISATION
          Container(
            padding: EdgeInsets.fromLTRB(20, 15, 20, 20),
            margin: EdgeInsets.fromLTRB(10, 25, 10, 0),
            decoration: BoxDecoration(
              color: columuncolor,
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(
                color: Color.fromRGBO(255, 255, 255, 1.0),
                width: 1.w,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade500,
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
                      "Adresse : Boulevard Triomphal LBV",
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 16.sp,
                      ),
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      "Tel : en cours de developement",
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 16.sp,
                        color: Colors.grey.shade700,
                      ),
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      "Horaire : lundi-vendredi 7h30-21h/ Dimanche-ferie 8h-20h",
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 16.sp,
                        color: Colors.grey.shade700,
                      ),
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      "Assurance : en cours de developpemt",
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 16.sp,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          //DEUXIEME EXEMPLE DE PHARMCIE
          Container(
            padding: EdgeInsets.fromLTRB(20, 15, 20, 20),
            margin: EdgeInsets.fromLTRB(10, 25, 10, 0),
            decoration: BoxDecoration(
              color: columuncolor,
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(
                color: Color.fromRGBO(255, 255, 255, 1.0),
                width: 1.w,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade500,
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
                      "PHARMACIE DES FORESTIERS",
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
                      "Adresse : Galerie de Mbolo LBV",
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 16.sp,
                      ),
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      "Tel : en cours de developement",
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 16.sp,
                        color: Colors.grey.shade700,
                      ),
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      "Horaire : lundi-vendredi 8H15-20h15/ Samedi 8h30-20h/ Dimanche 9h-18h",
                      style: GoogleFonts.manrope(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      "Assurance : en cours de developpemt",
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 16.sp,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // SUITE DE LA LISTE DES PHARMACIES MANUELLEMENT AJOUTER
          Container(
            padding: EdgeInsets.fromLTRB(20, 15, 20, 20),
            margin: EdgeInsets.fromLTRB(10, 25, 10, 0),
            decoration: BoxDecoration(
              color: columuncolor,
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(
                color: Color.fromRGBO(255, 255, 255, 1.0),
                width: 1.w,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade500,
                  blurRadius: 5,
                  offset: Offset(1, 4),
                ),
              ],
            ),
            //PHARMACIES
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "PHARMACIE D'AWONDO",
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
                      "Adresse : Feu rouge Gros Bouquet",
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 16.sp,
                      ),
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      "Tel : en cours de developement",
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 16.sp,
                        color: Colors.grey.shade700,
                      ),
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      "Horaire : ouvert 24h/24h 7j/7",
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 16.sp,
                        color: Colors.grey.shade700,
                      ),
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      "Assurance : en cours de developpemt",
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 16.sp,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

//RECHERCHE DES PHARMACIES
class CustomSearchParmacies extends SearchDelegate {
  List<String> allData = [
    'GRANDE PHARMACIE DES FORESTIERS',
    'GRANDE PHARMACIE PAULINE',
    "LA NOUVELLE PHARMACIE D'AWONDO",
    'PHARMACIE AVOLENZAME',
    'PHARMACIE CENTRALE DE GARDE',
    "PHARMACIE D'AKÉBÉ",
    "PHARMACIE D'AVORBAM",
    "PHARMACIE D'OLOUMI",
    'PHARMACIE DE BIKELE',
    'PHARMACIE DE GARDE BEAU SÉJOUR',
    'PHARMACIE DE GARDE DE NZENG-AYONG',
    'PHARMACIE DE GARDE DU PK6',
    "PHARMACIE DE L'EXPRESS J. J ET M.",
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

/*actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black),
            onPressed: () {
              showSearch(context: context, delegate: CustomSearchParmacies());
            },
          ),
        ],*/

class PharmacyServices extends StatelessWidget {
  const PharmacyServices({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      //Mise en place du texte et du conteneur Services
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Social',
            style: Theme.of(
              context,
            ).textTheme.titleLarge!.copyWith(fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 10.h),
          //Mise en place de la liste des services
          //Mise en place de la map pour faire appel directement a la classe data.services
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children:
                pharmacyservicesList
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
                              child: Column(
                                children: [
                                  Center(
                                    child: SvgPicture.asset(
                                      e.image,
                                      height: 47.h,
                                    ),
                                  ),
                                ],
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

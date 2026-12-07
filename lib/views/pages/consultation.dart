/*import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mitis/controllers/search_doctor.dart';
import 'package:mitis/views/components/styles/size_config.dart';
import 'package:mitis/views/components/styles/style.dart';
import 'package:mitis/views/database/datamedecins/catalog_card.dart';
import 'package:mitis/views/database/datamedecins/demo_data.dart';

const maincolor = Color.fromRGBO(63, 121, 88, 1.0);
const bgdcolor = Color(0xffFFFFFF);
const columuncolor = Color.fromRGBO(255, 255, 255, 1.0);

class Consultation extends StatefulWidget {
  const Consultation({super.key});

  @override
  State<Consultation> createState() => _ConsultationState();
}

class _ConsultationState extends State<Consultation> {
    // mise en place des couleurs
  // couleur utiliser comme couleur principale
  static const Color vert = Color.fromRGBO(118, 170, 70, 1.0);
  //couleur à l'interrieure des cartes
  static const Color colorcarte = Color.fromARGB(137, 229, 242, 222);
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
          Container(
            margin: EdgeInsets.only(top: 10),
            //MISE EN PAGE DU CORPS DE LA PAGE
            child: Column(
              //IMAGE
              children: [
                //LA MARGE ENTRE L'IMAGE ET LE TEXTE
                SizedBox(height: 5.h),
                //TEXTE
                Text(
                  "Consulter",
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 20.sp,
                    color: Colors.black,
                  ),
                ),
                Text(
                  "Médecins disponibles",
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 18.sp,
                    color: Colors.grey.shade600,
                  ),
                ),
                //LA MARGE ENTRE LES CHAMPS
                SizedBox(height: 20.h),
              ],
            ),
          ),
          Column(children: [SearchDoctor()]),
          SizedBox(height: 20.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 4.h),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 15.w,
                mainAxisSpacing: 10.h,
                childAspectRatio: 0.60,
              ),
              // APPELLE DE LA CLASS CATALOGCARD POUR AFFICHER LES ELEMENTS DANS LA GRILLE
              // POUR MODIFIER LES ELEMENTS DANS LA GRILLE, ON VA CHANGER LES PARAMETRES DANS DEMO_DATA, CATALOG_CARD ET MENU_ITEM
              itemCount: demoData2.length,
              itemBuilder:
                  (context, index) =>
                      CatalogHome(catalogItem: demoData2[index]),
            ),
          ),
        ],
      ),
    );
  }
}*/

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitis/controllers/search_doctor.dart';

class Consultation extends StatelessWidget {
  const Consultation({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F9),
      body: ListView(
        children: [
          SizedBox(height: 15.h),
          Center(
            child: Column(
              children: [
                Text(
                  "Consulter",
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 20.sp,
                    color: Colors.black,
                  ),
                ),
                Text(
                  "Médecins disponibles",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 18.sp,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          const SearchDoctor(),
          SizedBox(height: 30.h),
        ],
      ),
    );
  }
}
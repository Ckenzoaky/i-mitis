import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitis/views/database/datamedocs/infos_medocs.dart';
import 'package:mitis/views/database/datamedocs/menu_item_models.dart';

//ICI ON CREE LE CATALOG POUR GENERER AUTOMATIQUE LES INFOMARTION DES MEDECINS
// ON CREE UNE CLASS DE CATALOGUE QUE L'ON VA APPELER ENSUITE DANS LA PAGE CONSULTATION
const maincolor = Color.fromRGBO(63, 121, 88, 1.0);
const bgdcolor = Color(0xffFFFFFF);
const columuncolor = Color.fromRGBO(255, 255, 255, 1.0);

class CatalogMedoc extends StatelessWidget {
  const CatalogMedoc({super.key, required this.catalogItem});
  // ICI ON MET UNE FONCTION POUR AFFICHER LE CATALOGUE DES MEDECIN
  final MenuItemModelss catalogItem;

  @override
  Widget build(BuildContext context) {
    //final theme = Theme.of(context);
    return Card(
      //Mise en place des caracteristiques de la carte d'affichage
      margin: EdgeInsets.zero,
      //mise en place des bordures en rond
      //wight clip pour arrondir le conteneur de la carte
      clipBehavior: Clip.antiAlias,
      child: GestureDetector(
        onTap:
            () => Navigator.pushNamed(
              context,
              '/MedocsDetails',
              arguments: InfosMedocs(
                name: catalogItem.name,
                image: catalogItem.image,
                localisation: catalogItem.localisation,
                names: catalogItem.names,
                description: catalogItem.description,
                price: catalogItem.price,
                statut:catalogItem.statut,
                source:catalogItem.source,
                details:catalogItem.details,
              ),
            ),
        child: Container(
          padding: EdgeInsets.only(left: 10.w, top: 10.h, right: 10.w),
          margin: EdgeInsets.fromLTRB(10, 0, 10, 5),
          //mise en place des bordures du conteneur.
          decoration: BoxDecoration(
            color: columuncolor,
            borderRadius: BorderRadius.circular(20.0.r),
            border: Border.all(
              color: Color.fromRGBO(202, 202, 202, 1.0),
              width: 2.w,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.shade400,
                blurRadius: 5,
                offset: Offset(1, 4),
              ),
            ],
          ),
          //
          // Mise en du conteneur
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text(
                  catalogItem.name,
                  textAlign: TextAlign.justify,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 18.sp,
                    color: Colors.black,
                    height: 1.h,
                  ),
                ),
              ),
              //espacement entre les elements
              SizedBox(height: 10.h),
              //Mise en place de la classe description.
              //affichage de la specialisation du medecin
              Text(
                catalogItem.names,
                textAlign: TextAlign.justify,
                style: Theme.of(context).textTheme.titleSmall!.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 19.sp,
                  color: Colors.black87,
                  height: 1.h,
                ),
              ),
              SizedBox(height: 5.h),
              Text(
                catalogItem.description,
                textAlign: TextAlign.justify,
                style: Theme.of(context).textTheme.titleSmall!.copyWith(
                  fontWeight: FontWeight.w500,
                  fontSize: 17.sp,
                  color: Colors.grey.shade700,
                  height: 1.h,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitis/views/database/datamedecins/list_medecin.dart';
import 'package:mitis/views/database/datamedecins/menu_item_model.dart';

//ICI ON CREE LE CATALOG POUR GENERER AUTOMATIQUE LES INFOMARTION DES MEDECINS
// ON CREE UNE CLASS DE CATALOGUE QUE L'ON VA APPELER ENSUITE DANS LA PAGE CONSULTATION
const maincolor = Color.fromRGBO(63, 121, 88, 1.0);
const bgdcolor = Color(0xffFFFFFF);
const columuncolor = Color.fromRGBO(255, 255, 255, 1.0);

class CatalogHome extends StatelessWidget {
  const CatalogHome({super.key, required this.catalogItem});
  // ICI ON MET UNE FONCTION POUR AFFICHER LE CATALOGUE DES MEDECIN
  final MenuItemModel catalogItem;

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
              '/my_consultation_profil',
              arguments: Medecin(
                name: catalogItem.name,
                image: catalogItem.image,
                description: catalogItem.description,
                consultation: catalogItem.consultation,
                detailshomeswork: catalogItem.detailshomeswork,
                statut: catalogItem.statut,
                contact: catalogItem.contact,
              ),
            ),
        child: Container(
          //mise en place des bordures du conteneur.
          decoration: BoxDecoration(
            //border: Border.all( width: 0.0.w),
            color:Color(0xFFF5F6F9),
            borderRadius: BorderRadius.circular(10.0.r),
            border: Border.all(
              color: Color.fromRGBO(202, 202, 202, 1.0),
              width: 1.w,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.shade900,
                blurRadius: 5,
                offset: Offset(1, 4),
              ),
            ],
          ),
          padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 10.h),
          // Mise en du conteneur
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AspectRatio(
                aspectRatio: 12 / 12,
                //MISE EN PLACE DE CONTENEUR DE L'IMAGE
                //APPELLE DE LA CLASS IMAGE'CATALOGITEM.IMAGE'
                //CLIPRRECT POUR ARRONDIR L'IMAGE
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10.0.r),
                  child: Image.asset(catalogItem.image, fit: BoxFit.cover),
                ),
              ),
              //Mise en place de la classe name.
              //affichage du nom
              SizedBox(height: 10.h),
              Text(
                catalogItem.name,
                style: Theme.of(context).textTheme.titleMedium!.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 16.sp,
                  color: Colors.black,
                  height: 1.h,
                ),
              ),
              //espacement entre les elements
              SizedBox(height: 5.h),
              //Mise en place de la classe description.
              //affichage de la specialisation du medecin
              Text(
                catalogItem.description,
                style: Theme.of(context).textTheme.titleSmall!.copyWith(
                  fontWeight: FontWeight.w500,
                  fontSize: 16.sp,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

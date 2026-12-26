import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitis/views/components/styles/style.dart';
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
  // mise en place des couleurs
  // couleur utiliser comme couleur principale
  static const Color vert = Color.fromRGBO(118, 170, 70, 1.0);
  //couleur à l'interrieure des cartes
  static const Color colorcarte = Color.fromARGB(137, 229, 242, 222);
  @override
  Widget build(BuildContext context) {
    // mise en place du changement des couleurs en fonction
    // de l'etat de service du medecin
    final String statut = catalogItem.statut.toLowerCase();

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
    //final theme = Theme.of(context);
    return Container(
      // mise en place du background de la carte
      //les modification se paase ici
      decoration: BoxDecoration(
        color: AppStyle.background,
        border: Border.all(
          width: 1,
          color: AppStyle.lightGrey.withValues(alpha: 1),
        ),
        borderRadius: BorderRadius.circular(15.r),
        boxShadow: [
          BoxShadow(
            color: AppStyle.greyText.withValues(alpha: 0.1),
            blurRadius: 3,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: Card(
        color: Colors.transparent,
        //Mise en place des caracteristiques de la carte d'affichage
        //elevation pour mettre le font blanc sans aucune couleur
        elevation: 0,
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
                  localisation: catalogItem.localisation,
                  categorie: catalogItem.categorie,
                ),
              ),
          child: Container(
            //ici c'est l'ensemble de tout le conteneur
            // mise en place des bordures du conteneur.
            decoration: BoxDecoration(
              color: AppStyle.white,
              borderRadius: BorderRadius.circular(15.0.r),
              border: Border.all(
                width: 1,
                color: AppStyle.lightGrey.withValues(alpha: 0.2),
              ),
            ),
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
            // Mise en du conteneur
            // ici c'est l'allignement des elements dans le conteneur
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                AspectRatio(
                  aspectRatio: 12 / 12,
                  //MISE EN PLACE DE CONTENEUR DE L'IMAGE
                  //APPELLE DE LA CLASS IMAGE'CATALOGITEM.IMAGE'
                  //CLIPRRECT POUR ARRONDIR L'IMAGE
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 10.h,
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(100.0.r),
                      child: Container(
                        color: AppStyle.fondDouxZoneSecondaire,
                        child: Transform.scale(
                          origin: Offset(0, -70), // horizontal-vertical
                          scale: 1.35,
                          child: Image.asset(
                            catalogItem.image,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return const Center(
                                child: Icon(
                                  Icons.broken_image,
                                  size: 40,
                                  color: Colors.red,
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                //Mise en place de la classe name.
                //affichage du nom des medecins
                SizedBox(height: 5.h),
                Text(
                  catalogItem.name,
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    fontWeight: FontWeight.w800,
                    fontSize: 13.sp,
                    color: AppStyle.titrePrincipalElements,
                    
                  ),
                ),
                //espacement entre les elements
                SizedBox(height: 5.h),
                //Mise en place de la classe description.
                //affichage de la specialisation du medecin
                Text(
                  catalogItem.description,
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(
                    fontWeight: FontWeight.w400,
                    fontSize: 15.sp,
                    color: AppStyle.greyText,
                  ),
                ),
                SizedBox(height: 5.h),
                //Mise en place du statut.
                // voir si le medecin est en fonction ou pas
                Container(
                  height: 25.h,
                  width: 100.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50.r),
                    color: couleurStatut.withValues(alpha: 0.1),
                  ),
                  child: Center(
                    child: Text(
                      catalogItem.statut,
                      style: Theme.of(context).textTheme.bodySmall!.copyWith(
                        fontWeight: FontWeight.w800,
                        fontSize: 12.sp,
                        color: couleurStatut,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

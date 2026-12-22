import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitis/views/components/styles/style.dart';
import 'package:mitis/views/database/dataactualite/menu_item_models.dart';
import 'package:mitis/views/database/datamedocs/infos_medocs.dart';

//ICI ON CREE LE CATALOG POUR GENERER AUTOMATIQUE LES INFOMARTIONS DES MEDICAMENTS A PARTIR DE LA CLASS MENUITEMMODELS QUI CONTIENT LES INFORMATIONS DES MEDICAMENTS
// ON CREE UNE CARTE POUR AFFICHER LES INFORMATIONS DES MEDICAMENTS AVEC UNE IMAGE, UN NOM, UNE DESCRIPTION ET UN PRIX
class CatalogSante extends StatelessWidget {
  const CatalogSante({super.key, required this.catalogItem});
  // ICI ON MET UNE FONCTION POUR AFFICHER LE CATALOGUE DES MEDICAMENTS
  final MenuItemModels catalogItem;
  @override
  Widget build(BuildContext context) {
    // mise en place de la carte pour afficher les informations des medicaments
    return Container(
      decoration: BoxDecoration(
        color: AppStyle.background,
        border: Border.all(
          width: 1,
          color: AppStyle.lightGrey.withValues(alpha: 1),
        ),
        borderRadius: BorderRadius.circular(15.r),
        boxShadow: [
          BoxShadow(
            color: AppStyle.greyText.withValues(alpha: 0.2),
            blurRadius: 3,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Card(
        color: Colors.transparent,
        // ici on met la couleur de fond de la carte, l'elevation 0 pour faire disparaitre l'ombre de la carte, la shape on met aussi O pour faire disparaitre les bordures de la carte et side none pour faire disparaitre completement les bordures de la carte
        elevation: 0,
        //Mise en place des caracteristiques de la carte d'affichage
        margin: EdgeInsets.zero,
        //wight clip pour arrondir le conteneur de la carte
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            // ici ce widget aspect ratio pour faire en sorte que l'image de la carte soit toujours de la meme taille peu importe la taille de l'écran, on met un aspect ratio de 16/14 pour que l'image soit plus large que haute et qu'elle prenne toute la largeur de la carte
            AspectRatio(
              aspectRatio: 15 / 14,
              //MISE EN PLACE DE CONTENEUR DE L'IMAGE
              //APPELLE DE LA CLASS IMAGE'CATALOGITEM.IMAGE'
              //CLIPRRECT POUR ARRONDIR L'IMAGE
              child: GestureDetector(
                onTap:
                    () => Navigator.pushNamed(
                      context,
                      '/MedocsDetailss',
                      arguments: InfosMedocs(
                        name: catalogItem.name,
                        image: catalogItem.image,
                        localisation: catalogItem.localisation,
                        names: catalogItem.names,
                        description: catalogItem.description,
                        price: catalogItem.price,
                        statut: catalogItem.statut,
                        source: catalogItem.source,
                        details: catalogItem.details,
                      ),
                    ),
                //STACK POUR SUPERPOSER LES ELEMENTS DE LA CARTE
                // mise en place de l'image des medicaments et de l'icone d'ajout au favoris
                child: Stack(
                  // mise en place de l'alignement pour centrer l'image et positionner l'icone d'ajout au favoris en haut a droite de la carte
                  alignment: Alignment.center,
                  children: [
                    Center(
                      child: Image.asset(
                        catalogItem.image,
                        height: 90.h,
                        width: 90.w,
                        fit: BoxFit.contain,
                      ),
                    ),
                    //MISE EN PLACE DE L'ICONE D'AJOUT AU FAVORIS
                    // apres stack on met le widget positionned pour positionner l'icone d'ajout au favoris en haut a droite de la carte.
                    Positioned(
                      // positionnement de l'icone d'ajout au favoris en haut a droite de la carte
                      // la postion en haut en bas a gauche a droite de la carte.
                      right: 5.w,
                      top: 5.h,
                      // mise en place du conteneur de l'icone
                      child: GestureDetector(
                        onTap: () {
                          // en attente pour mettre le medicaments en favoris pour afficher les medicaments favoris dans la page de favoris
                        },
                        child: Icon(
                          Icons.favorite_outline_rounded,
                          size: 20.sp,
                          color: AppStyle.greyText.withValues(alpha: 0.5),
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // fin de la mise en place de l'image des medicaments et de l'icone dans la carte
            // espace entre l'image et le nom du medicament

            //MISE EN PLACE DE CONTENEUR POUR LE NOM DU MEDICAMENT
            //APPELLE DE LA CLASS IMAGE'CATALOGITEM.NAME'
            Text(
              catalogItem.name,
              textAlign: TextAlign.start,
              style: Theme.of(context).textTheme.titleSmall!.copyWith(
                fontSize: 13.sp,
                color: AppStyle.blackText,
                fontWeight: FontWeight.w400,
              ),
            ),
            SizedBox(height: 5.h),
            //MISE EN PLACE DE CONTENEUR DU BOUTTON POUR AFFICHER LE PRIX
            //APPELLE DE LA CLASS IMAGE'CATALOGITEM.PRICE'
            //MISE EN PLACE DE GESTTION DE BOUTTON
            Text(
              catalogItem.price,
              textAlign: TextAlign.start,
              style: Theme.of(context).textTheme.titleSmall!.copyWith(
                fontSize: 13.sp,
                fontWeight: FontWeight.w900,
                color: AppStyle.textesImportantIcones,
              ),
            ),
            SizedBox(height: 5.h),
          ],
        ),
      ),
    );
  }
}

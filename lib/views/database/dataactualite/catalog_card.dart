import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitis/views/database/dataactualite/menu_item_models.dart';
import 'package:mitis/views/database/datamedocs/infos_medocs.dart';

//ICI ON CREE LE CATALOG POUR GENERER AUTOMATIQUE LES INFOMARTIONS DES MEDICAMENTS A PARTIR DE LA CLASS MENUITEMMODELS QUI CONTIENT LES INFORMATIONS DES MEDICAMENTS
// ON CREE UNE CARTE POUR AFFICHER LES INFORMATIONS DES MEDICAMENTS AVEC UNE IMAGE, UN NOM, UNE DESCRIPTION ET UN PRIX
class CatalogSante extends StatelessWidget {
  const CatalogSante({super.key, required this.catalogItem});
  // ICI ON MET UNE FONCTION POUR AFFICHER LE CATALOGUE DES MEDICAMENTS
  final MenuItemModels catalogItem;
    static const Color vert = Color.fromRGBO(118, 170, 70, 1.0);
  //couleur à l'interrieure des cartes
  static const Color colorcarte = Color.fromARGB(137, 229, 242, 222);

  @override
  Widget build(BuildContext context) {
    // mise en place de la carte pour afficher les informations des medicaments
    return Card(
      // ici on met la couleur de fond de la carte, l'elevation 0 pour faire disparaitre l'ombre de la carte, la shape on met aussi O pour faire disparaitre les bordures de la carte et side none pour faire disparaitre completement les bordures de la carte
      color: Color((0xffffffff)),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(0),
        side: BorderSide.none,
      ),
      //Mise en place des caracteristiques de la carte d'affichage
      margin: EdgeInsets.zero,
      //wight clip pour arrondir le conteneur de la carte
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          // ici ce widget aspect ratio pour faire en sorte que l'image de la carte soit toujours de la meme taille peu importe la taille de l'écran, on met un aspect ratio de 16/14 pour que l'image soit plus large que haute et qu'elle prenne toute la largeur de la carte
          AspectRatio(
            aspectRatio: 16 / 14,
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
                      height: 100.h,
                      width: 100.w,
                      fit: BoxFit.cover,
                    ),
                  ),
                  //MISE EN PLACE DE L'ICONE D'AJOUT AU FAVORIS
                  // apres stack on met le widget positionned pour positionner l'icone d'ajout au favoris en haut a droite de la carte.
                  Positioned(
                    // positionnement de l'icone d'ajout au favoris en haut a droite de la carte
                    // la postion en haut en bas a gauche a droite de la carte.
                    right: 10.w,
                    top: 10.h,
                    // mise en place du conteneur de l'icone
                    child: Container(
                      height: 26.h,
                      width: 32.w,
                      decoration: BoxDecoration(
                        color: Color(0xffffffff),
                        borderRadius: BorderRadius.circular(5.0.r),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.shade200,
                            blurRadius: 1,
                            offset: Offset(0, 1),
                          ),
                        ],
                      ),
                      child: GestureDetector(
                        onTap: () {
                          // en attente pour mettre le medicaments en favoris pour afficher les medicaments favoris dans la page de favoris
                        },
                        child: Icon(
                          Icons.star_border_rounded,
                          size: 30.sp,
                          color: const Color.fromRGBO(118, 170, 70, 1.0),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // fin de la mise en place de l'image des medicaments et de l'icone dans la carte
          // espace entre l'image et le nom du medicament
          SizedBox(height: 5.h),
          //MISE EN PLACE DE CONTENEUR POUR LE NOM DU MEDICAMENT
          //APPELLE DE LA CLASS IMAGE'CATALOGITEM.NAME'
          SizedBox(
            width: double.infinity,
            child: Text(
              catalogItem.name,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                fontSize: 16.sp,
                fontWeight: FontWeight.w800,
                color: Color(0xff333333),
              ),
            ),
          ),
          SizedBox(height: 10.h),
          //MISE EN PLACE DE CONTENEUR POUR LA DESCRIPTION DU PRODUITS
          //APPELLE DE LA CLASS IMAGE'CATALOGITEM.DESCRIPTION'
          SizedBox(
            width: double.infinity,
            child: Text(
              catalogItem.localisation,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: Color(0xff333333),
              ),
            ),
          ),
          SizedBox(height: 5.h),
          //MISE EN PLACE DE CONTENEUR DU BOUTTON POUR AFFICHER LE PRIX
          //APPELLE DE LA CLASS IMAGE'CATALOGITEM.PRICE'
          //MISE EN PLACE DE GESTTION DE BOUTTON
          SizedBox(
            width: double.infinity,
            child: Text(
              catalogItem.price,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                fontSize: 14.sp,
                fontWeight: FontWeight.w700,
                color: const Color.fromRGBO(118, 170, 70, 1.0),
              ),
            ),
          ),
          SizedBox(height: 10.h),
        ],
      ),
    );
  }
}

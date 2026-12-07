import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitis/views/database/datamedicament/list_product_page.dart';
import 'package:mitis/views/database/datamedicament/menu_item_model.dart';

class CatalogCard extends StatelessWidget {
  const CatalogCard({super.key, required this.catalogItem});
  //LA FONCTION POUR AFFICHER LES PRODUITS
  final MenuItemModelsss catalogItem;
  // mise en place des couleurs
  // couleur utiliser comme couleur principale
  static const Color vert = Color.fromRGBO(118, 170, 70, 1.0);
  //couleur à l'interrieure des cartes
  static const Color colorcarte = Color.fromARGB(137, 229, 242, 222);

  @override
  Widget build(BuildContext context) {
    //  final theme = Theme.of(context);
    return Card(
      //MISE EN PLACE DES CARACTERISTIQUES DE LA CARTE
      margin: EdgeInsets.zero,
      //MISE EN PLACE DE BORDURE ROND
      //WIGHT CLIP POUR ARRONDIR LE CONTENEUR DE LA CARTE
      clipBehavior: Clip.antiAlias,
      child: GestureDetector(
        onTap:
            () => Navigator.pushNamed(
              context,
              '/my_produit_profil',
              arguments: ProductMedicament(
                medicament: catalogItem.medicament,
                image: catalogItem.image,
                pharmacie: catalogItem.pharmacie,
                localisation: catalogItem.localisation,
                prix: catalogItem.prix,
                categorie: catalogItem.categorie,
                contact: catalogItem.contact,
              ),
            ),
        child: Container(
          //Mise en place des bordures du conteneur.
          decoration: BoxDecoration(
            //MISE EN PLACE DE LA COULEUR DES BORDURES ET LEUR EPAISSEUR
            // mise en place de la couleur des bordures selon le theme
            border: Border.all(color: Colors.white, width: 0.5.w),
            borderRadius: BorderRadius.circular(10.0.r),
            //MISE EN PLACE DE LA COULEUR DU CONTENEUR DES PRODUITS
            // mise en place de la couleur du conteneur selon le theme
            color: colorcarte,
          ),
          //MISE EN PLACE DE CONTENEUR
          padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 5.h),
          //AFFICHER LES PRODUITS LE RATION DE L'IMAGE DANS LE CONTENEUR
          //SELON LE RATION DE L'IMAGE ZOOM OU NON
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Ajustement de la taille du conteneur
              AspectRatio(
                aspectRatio: 18 / 10,
                //MISE EN PLACE DE CONTENEUR DE L'IMAGE
                //APPELLE DE LA CLASS IMAGE'CATALOGITEM.IMAGE'
                //CLIPRRECT POUR ARRONDIR L'IMAGE
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10.r),
                  child: Image.asset(catalogItem.image, fit: BoxFit.cover),
                ),
              ),
              SizedBox(height: 5.h),
              // Ajout du nom des pharmacie, ajoute manuel des elements a travers les classe creer dans menu_item_model; en attendant les information des apis
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: Text(
                  catalogItem.pharmacie,
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 20.sp,
                  ),
                ),
              ),
              SizedBox(height: 15.h),
              // Ajout de la localisation des pharmacie, ajoute manuel des elements a travers les classe creer dans menu_item_model; en attendant les information des apis
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: Row(
                  children: [
                    // texte de localisation
                    Text(
                      catalogItem.localisation,
                      style: Theme.of(context).textTheme.titleSmall!.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: 15.sp,
                      ),
                    ),
                    Spacer(),
                    // icon de lecalisation
                    Icon(Icons.location_on, color: vert, size: 20.sp),
                  ],
                ),
              ),
              SizedBox(height: 5.h),
              // Ajout de l'assurance des pharmacie, ajoute manuel des elements a travers les classe creer dans menu_item_model; en attendant les information des apis
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: Row(
                  children: [
                    // texte de l'assurance
                    Text(
                      catalogItem.categorie,
                      style: Theme.of(context).textTheme.titleSmall!.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: 15.sp,
                      ),
                    ),
                    Spacer(),
                    // icon de localisation
                    Icon(
                      Icons.assignment_turned_in_rounded,
                      color: vert,
                      size: 20.sp,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 5.h),
              // Ajout du prix des pharmacie, ajoute manuel des elements a travers les classe creer dans menu_item_model; en attendant les information des apis
              // Prix
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: Row(
                  children: [
                    // texte du prix
                    Text(
                      catalogItem.prix,
                      style: Theme.of(context).textTheme.titleSmall!.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: 15.sp,
                      ),
                    ),
                    Spacer(),
                    // icon de prix
                    Icon(
                      Icons.assignment_turned_in_rounded,
                      color: vert,
                      size: 20.sp,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10.h),
              // Ajout du conatct, ajoute manuel des elements a travers les classe creer dans menu_item_model; en attendant les information des apis
              // Contact
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: Row(
                  children: [
                    // contact des pharmacies
                    Text(
                      catalogItem.contact,
                      style: Theme.of(context).textTheme.titleSmall!.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: 16.sp,
                      ),
                    ),
                    Spacer(),
                    // icon de du telephone
                    Icon(Icons.call, color: vert, size: 20.sp),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

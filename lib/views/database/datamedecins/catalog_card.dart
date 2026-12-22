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
                localisation: catalogItem.localisation,
                categorie: catalogItem.categorie,
              ),
            ),
        child: Container(
          //mise en place des bordures du conteneur.
          decoration: BoxDecoration(
            color: colorcarte,
            borderRadius: BorderRadius.circular(15.0.r),
            border: Border.all(color: colorcarte),
          ),
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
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
                  borderRadius: BorderRadius.circular(15.0.r),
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
              //Mise en place de la classe name.
              //affichage du nom
              SizedBox(height: 10.h),
              Text(
                catalogItem.name,
                style: Theme.of(context).textTheme.titleMedium!.copyWith(
                  fontWeight: FontWeight.w500,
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
                style: Theme.of(context).textTheme.bodySmall!.copyWith(
                  fontWeight: FontWeight.w500,
                  fontSize: 15.sp,
                  color: Colors.black,
                ),
              ),
              //Mise en place de la classe description.
              //affichage de la specialisation du medecin
              Text(
                catalogItem.statut,
                style: Theme.of(context).textTheme.bodySmall!.copyWith(
                  fontWeight: FontWeight.w500,
                  fontSize: 12.sp,
                  color: couleurStatut,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitis/views/components/styles/style.dart';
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
      margin: EdgeInsets.zero,
      elevation: 3, // Ombre autour de la carte
      shadowColor: AppStyle.greyText.withValues(alpha: 0.2),
      color: AppStyle.white,
      surfaceTintColor: Colors.transparent,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
        side: BorderSide(
          color: AppStyle.greyText.withValues(alpha: 0.2),
          width: 0.2,
        ),
      ),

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

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ==========================================
            // PREMIÈRE PARTIE : IMAGE DU MÉDICAMENT
            // ==========================================
            Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  fit: BoxFit.cover,
                  image: AssetImage(AppStyle.backmedoc),
                ),
              ),
              padding: EdgeInsets.all(5.w),

              child: AspectRatio(
                aspectRatio: 18 / 9,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 25),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10.r),
                          child: Image.asset(
                            catalogItem.image,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),

                    // Bouton favori
                    Positioned(
                      top: 4.h,
                      right: 10.w,
                      child: Container(
                        height: 28.h,
                        width: 34.w,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.9),
                          borderRadius: BorderRadius.circular(15.r),
                          boxShadow: [
                            BoxShadow(
                              color: AppStyle.greyText.withValues(alpha: 0.17),
                              blurRadius: 5,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: IconButton(
                          padding: EdgeInsets.zero,
                          onPressed: () {
                            // Action favoris
                          },
                          icon: Icon(
                            Icons.favorite_border_rounded,
                            color: AppStyle.textesImportantIcones,
                            size: 24.sp,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // ==========================================
            // DEUXIÈME PARTIE : INFORMATIONS PHARMACIE
            // FOND BLANC
            // ==========================================
            Container(
              width: double.infinity,
              color: AppStyle.white,
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 5.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Nom de la pharmacie
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: Text(
                      catalogItem.pharmacie,
                      style: Theme.of(context).textTheme.titleLarge!.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: 20.sp,
                        color: AppStyle.blackText,
                      ),
                    ),
                  ),

                  SizedBox(height: 10.h),

                  // Localisation
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: Row(
                      children: [
                        Icon(
                          Icons.location_on,
                          color: AppStyle.degradeIconesAccents,
                          size: 24.sp,
                        ),
                        SizedBox(width: 8.w),
                        Expanded(
                          child: Text(
                            catalogItem.localisation,
                            style: Theme.of(
                              context,
                            ).textTheme.titleSmall!.copyWith(
                              fontWeight: FontWeight.w600,
                              fontSize: 13.sp,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 12.h),

                  // Mise en place de categorie et prix dans un conteneur
                  // Aligne des elements avec Row
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: Row(
                      children: [
                        // CONTENEUR CATEGORIES
                        Flexible(
                          flex: 2,
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 10.w,
                              vertical: 8.h,
                            ),
                            decoration: BoxDecoration(
                              color: AppStyle.fondDouxZoneSecondaire.withValues(
                                alpha: 0.4,
                              ),
                              borderRadius: BorderRadius.circular(20.r),
                            ),
                            // Mise en place de l'icone assurance
                            child: Row(
                              children: [
                                Icon(
                                  Icons.apartment,
                                  color: AppStyle.degradeIconesAccents
                                      .withValues(alpha: 0.7),
                                  size: 24.sp,
                                ),
                                SizedBox(width: 10.w),
                                Expanded(
                                  child: Text(
                                    catalogItem.categorie,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleSmall!.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 13.sp,
                                      color: AppStyle.titrePrincipalElements,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        SizedBox(width: 20.w),

                        // CONTENEUR PRIX
                        Flexible(
                          flex: 3,
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 10.w,
                              vertical: 8.h,
                            ),
                            decoration: BoxDecoration(
                              color: AppStyle.fondDouxZoneSecondaire.withValues(
                                alpha: 0.4,
                              ),
                              borderRadius: BorderRadius.circular(20.r),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.gpp_good,
                                  color: AppStyle.degradeIconesAccents,
                                  size: 24.sp,
                                ),
                                SizedBox(width: 5.w),
                                Expanded(
                                  child: Text(
                                    catalogItem.prix,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleSmall!.copyWith(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 13.sp,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 5.h),
                  // la ligne qui divise
                  const Divider(
                    height: 16,
                    thickness: 1,
                    color: AppStyle.lightGrey,
                  ),
                  SizedBox(height: 5.h),
                  // Contact
                  // mise en place du conteneur contact
                  // on met tout dans la row pour que les elements s'allignent
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: Row(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              Container(
                                height: 30.h,
                                width: 32.w,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15.r),
                                  color: AppStyle.background.withValues(
                                    alpha: 0.3,
                                  ),
                                ),
                                child: Icon(
                                  Icons.call_rounded,
                                  color: AppStyle.degradeIconesAccents,
                                  fontWeight: FontWeight.bold,
                                  size: 26.sp,
                                ),
                              ),
                              SizedBox(width: 6.w),
                              Text(
                                catalogItem.contact,
                                style: Theme.of(
                                  context,
                                ).textTheme.titleSmall!.copyWith(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16.sp,
                                ),
                              ),
                            ],
                          ),
                        ),
                        // conteneur du bouton
                        // mise en place de la des elements
                        //du conteneur et du bouton
                        Container(
                          height: 36.h,
                          width: 56.w,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.bottomLeft,
                              end: Alignment.centerRight,
                              colors: [
                                AppStyle.degradeIconesAccents.withValues(
                                  alpha: 0.7,
                                ),
                                AppStyle.degradeIconesAccents.withValues(
                                  alpha: 1,
                                ),

                                AppStyle.textesImportantIcones,
                              ],
                            ),
                            borderRadius: BorderRadius.circular(17.r),
                          ),
                          child: Icon(
                            Icons.call_rounded,
                            color: AppStyle.white,
                            size: 26.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

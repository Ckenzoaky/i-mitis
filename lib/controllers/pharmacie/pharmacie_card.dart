import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitis/views/components/styles/style.dart';

class PharmacieCard extends StatelessWidget {
  final Map<String, dynamic> pharmacie;
  final double distance;
  // CARTE DE PHARMACIE// LA LISTE DES PHARMACIE AFFICHER AVEC L'API 'https://overpass-api.de/api/interpreter'.

  const PharmacieCard({
    super.key,
    required this.pharmacie,
    this.distance = double.infinity,
  });
  // Mise en place des informations
  // Affichage des informations de la pharmacie
  Widget _info(BuildContext context, IconData icon, dynamic valeur) {
    if (valeur == null ||
        valeur.toString().isEmpty ||
        valeur == 'Non disponible') {
      return const SizedBox.shrink();
    }
    // Ici c'est la mise en place du texte et les icones des pharmacies sur la carte
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        children: [
          // conteneur des icones et decoration
          Container(
            height: 28.h,
            width: 34.w,
            decoration: BoxDecoration(
              color: AppStyle.lightGrey.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(50.r),
            ),
            // icones
            child: Icon(
              icon,
              color: AppStyle.textesImportantIcones,
              size: 24.sp,
            ),
          ),
          // espacement
          SizedBox(width: 15.w),
          // espacement
          // mise en place du texte qui est dans le conteneur
          // decoration et couleur du texte
          Expanded(
            child: Text(
              valeur.toString(),
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                fontSize: 15.sp,
                color: AppStyle.blackText,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Mise en place des elements a l'interieur de conteneur
  // la carte
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 5.h),
      // mise en place du conteneur avec la decoration
      child: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppStyle.backmedoc),
            colorFilter: ColorFilter.mode(
              Colors.white.withValues(alpha: 0.9),
              BlendMode.modulate,
            ),
            fit: BoxFit.cover,
          ),
          borderRadius: BorderRadius.circular(20.r),
          boxShadow: [
            BoxShadow(
              color: AppStyle.greyText.withValues(alpha: 0.1),
              blurRadius: 3,
              offset: const Offset(0, 1),
            ),
          ],
          border: Border.all(width: 1, color: AppStyle.lightGrey),
        ),
        // mise en place de la carte
        child: Card(
          color: Colors.transparent,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Padding(
            padding: EdgeInsets.all(10.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // En-tête de la pharmacie
                // mise en place du haut de la carte, icone + nom de pharmacie
                Row(
                  children: [
                    Container(
                      height: 34.h,
                      width: 40.w,
                      decoration: BoxDecoration(
                        color: AppStyle.fondDesIconesCartes.withValues(
                          alpha: 0.5,
                        ),
                        borderRadius: BorderRadius.circular(15.r),
                      ),
                      child: Icon(
                        Icons.local_hospital_rounded,
                        color: AppStyle.textesImportantIcones,
                        size: 30.sp,
                      ),
                    ),
                    // espacement
                    SizedBox(width: 10.w),
                    // espacement
                    // debut du texte pharmacie
                    Expanded(
                      child: Text(
                        pharmacie['nom']?.toString() ?? 'Pharmacie sans nom',
                        style: Theme.of(context).textTheme.titleLarge!.copyWith(
                          fontWeight: FontWeight.w900,
                          fontSize: 16.sp,
                          color: AppStyle.blackText,
                        ),
                      ),
                    ),
                  ],
                ),
                // espacement
                SizedBox(height: 7.h),
                // espacement
                // Séparateur
                // ligne de separation
                Padding(
                  padding: EdgeInsets.only(left: 50.w),
                  child: Divider(
                    height: 1,
                    thickness: 1.5,
                    color: AppStyle.greyText.withValues(alpha: 0.1),
                  ),
                ),
                // espacement
                SizedBox(height: 15.h),
                // espacement
                // Informations de la pharmacie
                // adresse
                _info(context, Icons.location_on, pharmacie['adresse']),
                //ville
                _info(context, Icons.location_city, pharmacie['ville']),
                // heure
                _info(context, Icons.access_time, pharmacie['horaires']),
                // telephone
                _info(context, Icons.phone, pharmacie['telephone']),
                // pharmacie de garde
                _info(context, Icons.nights_stay_sharp, pharmacie['de_garde']),
                // Distance
                if (distance != double.infinity)
                  _info(
                    context,
                    Icons.near_me,
                    '${distance.toStringAsFixed(1)}  km de vous',
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

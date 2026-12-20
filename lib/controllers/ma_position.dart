import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitis/views/components/styles/style.dart';

class UserInfo extends StatelessWidget {
  const UserInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      //re-organisation de la localisaton de l'utilisateurs
      decoration: BoxDecoration(
        //mise en place du conteneur, bodure et la couleur
        borderRadius: BorderRadius.circular(20.0.r),
        color: AppStyle.fondDouxZoneSecondaire.withValues(alpha: 0.1),
        border: Border.all(
          width: 1,
          color: AppStyle.lightGrey.withValues(alpha: 0.5),
        ),
        boxShadow: [
          BoxShadow(
            color: AppStyle.lightGrey.withValues(alpha: 0.5),
            blurRadius: 2,
            offset: Offset(1, 3),
          ),
        ],
      ),
      // padding pour espacer les elements dans le conteneur
      padding: EdgeInsets.only(left: 10.w, right: 10.w),
      // mise en place de l'interieur du conteneur
      child: ListTile(
        horizontalTitleGap: 4.w,
        minLeadingWidth: 0,
        leading: ShaderMask(
          shaderCallback:
              (bounds) => const LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  AppStyle.degradeIconesAccents,
                  AppStyle.textesImportantIcones,
                  AppStyle.titrePrincipalElements,
                ],
              ).createShader(bounds),
          child: Icon(
            Icons.location_on_sharp,
            color: Colors.white,
            size: 30.sp,
          ),
        ),
        contentPadding: EdgeInsets.zero,
        title: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "VOUS ETES ACTUELLEMENT A,",
              style: Theme.of(context).textTheme.titleSmall!.copyWith(
                fontWeight: FontWeight.w500,
                color: AppStyle.greyText.withValues(alpha: 0.6),
                fontSize: 12.sp,
              ),
            ),
            Text(
              "Akanda, GA",
              style: Theme.of(context).textTheme.titleMedium!.copyWith(
                fontWeight: FontWeight.w700,
                color: AppStyle.blackText,
                fontSize: 16.sp,
              ),
            ),
          ],
        ),
        // mise en place de l'emplacement de l'utilisateur avec l'icone de localisation
        // mise en place de l'icone de localisation pour rediriger vers la page de localisation
        trailing: GestureDetector(
          onTap: () => Navigator.pushNamed(context, '/MyLocalisation'),
          child: ShaderMask(
            shaderCallback:
                (bounds) => const LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    AppStyle.degradeIconesAccents,
                    AppStyle.textesImportantIcones,
                    AppStyle.textesImportantIcones,
                  ],
                ).createShader(bounds),
            child: Icon(Icons.radar_outlined, color: Colors.white, size: 30.sp),
          ),
        ),
      ),
    );
  }
}

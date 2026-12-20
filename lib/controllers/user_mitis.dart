import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitis/views/components/styles/style.dart';

class UserMitis extends StatelessWidget {
  final String? avatarUrl;
  final VoidCallback? onProfileTap;

  const UserMitis({super.key, this.avatarUrl, this.onProfileTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.only(left: 5.w, right: 5.w),
      title: Text(
        "MITIS",
        style: Theme.of(context).textTheme.titleLarge!.copyWith(
          fontWeight: FontWeight.w700,
          color: AppStyle.titrePrincipalElements,
          fontSize: 16.sp,
        ),
      ),
      subtitle: Text(
        "Assistant digital de santé",
        style: Theme.of(context).textTheme.titleMedium!.copyWith(
          fontWeight: FontWeight.w600,
          color: AppStyle.textesImportantIcones,
          fontSize: 12.sp,
        ),
      ),
      leading: Container(
        height: 42.h,
        width: 38.w,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppStyle.mitislogo),
            fit: BoxFit.cover,
          ),
        ),
      ),

      trailing: Container(
        //epaisseur du degradé du premier cercle
        padding: EdgeInsets.all(2.r),
        // decoration du conteneur
        decoration: BoxDecoration(
          //mise en place du degradé
          shape: BoxShape.circle,
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppStyle.textesImportantIcones,
              AppStyle.degradeIconesAccents,
              AppStyle.fondDesIconesCartes,
            ],
          ),
          // couleur de l'ombre
          boxShadow: [
            BoxShadow(
              color: AppStyle.fondDouxZoneSecondaire.withValues(alpha: 1),
              blurRadius: 8,
              offset: Offset(1, 3),
            ),
          ],
        ),
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(width: 1, color: AppStyle.background),
            borderRadius: BorderRadius.circular(100.r),
          ),
          child: GestureDetector(
            onTap: onProfileTap,
            child: Container(
              height: 48.h,
              width: 50.w,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 229, 242, 222),
                borderRadius: BorderRadius.circular(70.r),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(70.r),
                child:
                    avatarUrl != null && avatarUrl!.isNotEmpty
                        ? Image.network(
                          avatarUrl!,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Image.asset(
                              AppStyle.profile,
                              fit: BoxFit.cover,
                            );
                          },
                        )
                        : Image.asset(AppStyle.profile, fit: BoxFit.cover),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

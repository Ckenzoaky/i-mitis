/*import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitis/views/components/styles/style.dart';

class UserMitis extends StatelessWidget {
  const UserMitis({super.key});
  //mise en place de la apparbarr logo slogan et profile de l'utilisateur
  @override
  Widget build(BuildContext context) {
    return ListTile(
      // marge entre le logo le profil et le les bords de l'ecran
      contentPadding: EdgeInsets.only(left: 5.w, right: 5.w),
      title: Text(
        "MITIS",
        style: Theme.of(context).textTheme.titleSmall!.copyWith(
          fontWeight: FontWeight.w700,
          color: Colors.black45,
          fontSize: 12.sp,
        ),
      ),
      subtitle: Text(
        "Assistant digital de santé",
        style: Theme.of(context).textTheme.titleMedium!.copyWith(
          fontWeight: FontWeight.w600,
          color: const Color.fromRGBO(118, 170, 70, 1.0),
          fontSize: 12.sp,
        ),
      ),
      // mise en place du logo de l'application mitis avec un conteneur et une image
      leading: Container(
        padding: EdgeInsets.all(6.w),
        decoration: BoxDecoration(
          color: Color.fromARGB(255, 229, 242, 222),
          borderRadius: BorderRadius.circular(10.0.r),
        ),
        child: Container(
          height: 26.h,
          width: 28.w,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(AppStyle.mitislogo),
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
      // mise en place du profil de l'utilisateur avec un conteneur et une image
      trailing: GestureDetector(
        onTap: () => Navigator.pushNamed(context, '/Utilisateur'),
        child: Container(
          margin: EdgeInsets.only(right: 10),
          height: 44.h,
          width: 50.w,
          decoration: BoxDecoration(
            color: Color.fromARGB(255, 229, 242, 222),
            image: DecorationImage(
              image: AssetImage(AppStyle.profile),
              fit: BoxFit.cover,
              repeat: ImageRepeat.repeat,
            ),
            borderRadius: BorderRadius.circular(40.0.r),
          ),
        ),
      ),
    );
  }
}*/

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
        style: Theme.of(context).textTheme.titleSmall!.copyWith(
          fontWeight: FontWeight.w700,
          color: Colors.black45,
          fontSize: 12.sp,
        ),
      ),

      subtitle: Text(
        "Assistant digital de santé",
        style: Theme.of(context).textTheme.titleMedium!.copyWith(
          fontWeight: FontWeight.w600,
          color: const Color.fromRGBO(118, 170, 70, 1.0),
          fontSize: 12.sp,
        ),
      ),

      leading: Container(
        padding: EdgeInsets.all(6.w),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 229, 242, 222),
          borderRadius: BorderRadius.circular(10.0.r),
        ),
        child: Container(
          height: 26.h,
          width: 28.w,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(AppStyle.mitislogo),
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),

      trailing: GestureDetector(
        onTap: onProfileTap,
        child: Container(
          margin: EdgeInsets.only(right: 10.w),
          height: 44.h,
          width: 50.w,
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 229, 242, 222),
            borderRadius: BorderRadius.circular(40.0.r),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(40.0.r),
            child:
                avatarUrl != null && avatarUrl!.isNotEmpty
                    ? Image.network(
                      avatarUrl!,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Image.asset(AppStyle.profile, fit: BoxFit.cover);
                      },
                    )
                    : Image.asset(AppStyle.profile, fit: BoxFit.cover),
          ),
        ),
      ),
    );
  }
}

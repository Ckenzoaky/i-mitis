import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UserInfo extends StatelessWidget {
  const UserInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 10.w, right: 10.w),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        title: Padding(
          padding: const EdgeInsets.only(bottom: 0),
          child: Text(
            "Pharmacies proche",
            style: Theme.of(context).textTheme.titleSmall!.copyWith(
              fontWeight: FontWeight.w700,
              color: const Color.fromRGBO(118, 170, 70, 1.0),
              fontSize: 12.sp,
            ),
          ),
        ),

        subtitle: Text(
          "Pharmacie de la Grace, Avorbam",
          style: Theme.of(context).textTheme.titleMedium!.copyWith(
            fontWeight: FontWeight.w500,
            color: Color(0xff333333),
            fontSize: 13.sp,
          ),
        ),
        leading: GestureDetector(
          onTap: () => Navigator.pushNamed(context, '/MyLocalisation'),
          child: Container(
            height: 32.h,
            width: 36.w,
            decoration: BoxDecoration(
              color: const Color.fromRGBO(229, 242, 222, 1.0),
              borderRadius: BorderRadius.circular(10.0.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade300,
                  blurRadius: 1,
                  offset: Offset(0, 1),
                ),
              ],
            ),
            child: Center(
              child: Icon(
                Icons.location_on_outlined,
                color: const Color.fromRGBO(118, 170, 70, 1.0),
                size: 26.sp,
              ),
            ),
          ),
        ),
        // Icon de flèche à droite
        // mise en place de l'action de la flèche pour rediriger vers la page de localisation
        trailing: GestureDetector(
          onTap: () => Navigator.pushNamed(context, '/MyLocalisation'),
          child: Icon(
            Icons.arrow_forward_ios_rounded,
            color: const Color.fromRGBO(118, 170, 70, 1.0),
            size: 22.sp,
          ),
        ),
      ),
    );
  }
}

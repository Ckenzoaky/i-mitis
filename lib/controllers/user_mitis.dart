import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitis/views/components/styles/style.dart';

class UserMitis extends StatelessWidget {
  const UserMitis({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Padding(
        padding: const EdgeInsets.only(bottom: 2),
        child: Text(
          "MITIS",
          style: Theme.of(context).textTheme.titleSmall!.copyWith(
            fontWeight: FontWeight.w800,
            color: Colors.grey,
            fontSize: 14.sp,
          ),
        ),
      ),
      subtitle: Text(
        "Votre assistant digital de santé",
        style: Theme.of(context).textTheme.titleMedium!.copyWith(
          fontWeight: FontWeight.w600,
          color: Color(0xff107838),
          fontSize: 12.sp,
        ),
      ),
      leading: GestureDetector(
        onTap: () => Navigator.pushNamed(context, '/Utilisateur'),
        child: Container(
          margin: EdgeInsets.only(left: 10),
          height: 50.h,
          width: 50.w,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(AppStyle.mitislogo),
              fit: BoxFit.cover,
              repeat: ImageRepeat.repeat,
            ),
            borderRadius: BorderRadius.circular(50.0.r),
          ),
        ),
      ),
      trailing: GestureDetector(
        onTap: () => Navigator.pushNamed(context, '/Utilisateur'),
        child: Container(
          margin: EdgeInsets.only(right: 10),
          height: 40.h,
          width: 44.w,
          decoration: BoxDecoration(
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
}

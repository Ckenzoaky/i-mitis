import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitis/views/components/styles/style.dart';

class MyBottomSpeak extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  const MyBottomSpeak({super.key, required this.text, required this.onTap});
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width * 0.92,
        height: height * 0.06,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.bottomRight,
            colors: [
              AppStyle.degradeIconesAccents,
              AppStyle.boutonElementsActifs,
              AppStyle.textesImportantIcones,
            ],
          ),
          borderRadius: BorderRadius.circular(20.r),
          boxShadow: [
            BoxShadow(
              color: AppStyle.greyText.withValues(alpha: 0.4),
              blurRadius: 5,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.call, color: AppStyle.white),
            SizedBox(width: 10.w),
            Text(
              text,
              style: Theme.of(context).textTheme.titleMedium!.copyWith(
                fontWeight: FontWeight.w600,
                fontSize: 18.sp,
                color: AppStyle.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

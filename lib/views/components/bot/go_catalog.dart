import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitis/views/components/styles/style.dart';

class GoCatalog extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  const GoCatalog({super.key, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width * 0.4,
        height: height * 0.07,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppStyle.boutonElementsActifs,
              AppStyle.textesImportantIcones,
              AppStyle.titrePrincipalElements
            ],
          ),
          border: Border.all(width:1, color:  AppStyle.lightGrey),
          borderRadius: BorderRadius.circular(25.0.r),
        ),
        child: Center(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                text,
                style: Theme.of(context).textTheme.titleMedium!.copyWith(
                  fontSize: 14.sp,
                  color: AppStyle.white,
                  fontWeight: FontWeight.w900,
                ),
              ),
              SizedBox(width: 10),
              Container(
                height: 22.h,
                width: 26.w,
                decoration: BoxDecoration(
                  color: AppStyle.white,
                  borderRadius: BorderRadius.circular(50.r),
                ),
                child: Icon(Icons.arrow_forward_ios_rounded, size: 17.sp, color: AppStyle.textesImportantIcones,fontWeight: FontWeight.w900,),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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
        width: width * 0.6,
        height: height * 0.07,
        decoration: BoxDecoration(
          color: const Color.fromRGBO(118, 170, 70, 1.0),
          borderRadius: BorderRadius.circular(15.0.r),
        ),
        child: Center(
          child: Text(
            text,
            style: Theme.of(context).textTheme.titleMedium!.copyWith(
              fontSize: 14.sp,
              color: Color(0xffFFFFFF),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}

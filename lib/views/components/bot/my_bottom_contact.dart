import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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
        width: width * 0.7,
        height: height * 0.05,
        decoration: BoxDecoration(
          color: Color(0xff107838),
          borderRadius: BorderRadius.circular(12.r),
          //border: Border.all(color: Colors.black, width: 1.w),
          boxShadow: const [
            BoxShadow(color: Colors.black, blurRadius: 4, offset: Offset(1, 2)),
          ],
        ),
        child: Center(
          child: Text(
            text,
            style: Theme.of(context).textTheme.titleMedium!.copyWith(
              fontWeight: FontWeight.w600,
              fontSize: 18.sp,
              color: Color(0xffFFFFFF),
            ),
          ),
        ),
      ),
    );
  }
}

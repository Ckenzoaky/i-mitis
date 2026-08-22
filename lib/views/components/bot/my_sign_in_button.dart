import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MySignInButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  const MySignInButton({super.key, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: height * 0.07,
        decoration: BoxDecoration(
          color: const Color.fromRGBO(118, 170, 70, 1.0),
          borderRadius: BorderRadius.circular(25.r),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade400,
              blurRadius: 3,
              offset: Offset(1, 2),
            ),
          ],
        ),
        child: Center(
          child: Text(
            text,
            style: Theme.of(context).textTheme.titleMedium!.copyWith(
              fontWeight: FontWeight.w600,
              fontSize: 24.sp,
              color: Color(0xffFFFFFF),
            ),
          ),
        ),
      ),
    );
  }
}

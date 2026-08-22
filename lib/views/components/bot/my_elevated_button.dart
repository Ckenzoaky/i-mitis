import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

const maincolor = Color.fromRGBO(63, 121, 88, 1.0);
const bgdcolor = Color.fromRGBO(249, 249, 249, 1.0);
const columuncolor = Color.fromRGBO(255, 255, 255, 1.0);

class MyElevatedButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  const MyElevatedButton({super.key, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width * 0.5,
        height: height * 0.06,
        decoration: BoxDecoration(
          color: Color(0xff107838),
          borderRadius: BorderRadius.circular(25.r),
          border: Border.all(
            color: Color.fromRGBO(202, 202, 202, 1.0),
            width: 1.w,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade400,
              blurRadius: 5,
              offset: Offset(1, 4),
            ),
          ],
        ),
        child: Center(
          child: Text(
            text,
            style: Theme.of(context).textTheme.titleMedium!.copyWith(
              fontSize: 16.sp,
              color: Color(0xffFFFFFF),
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}

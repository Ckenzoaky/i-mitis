import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MyBottomSpeak extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  const MyBottomSpeak({super.key, required this.text, required this.onTap});
  static const Color vert = Color.fromRGBO(118, 170, 70, 1.0);
  //couleur à l'interrieure des cartes
  static const Color colorcarte = Color.fromARGB(137, 229, 242, 222);

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width * 0.8,
        height: height * 0.06,
        decoration: BoxDecoration(
          color: vert,
          borderRadius: BorderRadius.circular(20.r),
          boxShadow: const [
            BoxShadow(color: colorcarte, blurRadius: 5, offset: Offset(2, 3)),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              text,
              style: Theme.of(context).textTheme.titleMedium!.copyWith(
                fontWeight: FontWeight.w600,
                fontSize: 18.sp,
                color: Color(0xffFFFFFF),
              ),
            ),
            SizedBox(width: 50.w),
            Icon(Icons.call, color: const Color(0xffFFFFFF)),
          ],
        ),
      ),
    );
  }
}

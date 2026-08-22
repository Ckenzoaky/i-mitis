import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

const maincolor = Color.fromRGBO(63, 121, 88, 1.0);
const bgdcolor = Color.fromRGBO(249, 249, 249, 1.0);
const columuncolor = Color.fromRGBO(255, 255, 255, 1.0);

//CREATION DE LA FONCTION REDIRIGER L'UTILISATEUR A LA PAGE D'INSCRIPTION (1)
class PageStart extends StatefulWidget {
  const PageStart({super.key});

  @override
  State<PageStart> createState() => _PageStartState();
}

class _PageStartState extends State<PageStart> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3), () {
      // ignore: use_build_context_synchronously
      Navigator.pushReplacementNamed(context, '/MyScaffoldPagState');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffFFFFFF),
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/images/mitis-fav-icone-simple-v.f.png",
              width: 150.h,
            ),
            Text(
              "Votre assistant digital de santé!",
              style: Theme.of(context).textTheme.titleMedium!.copyWith(
                fontWeight: FontWeight.w600,
                letterSpacing: 1.5.sp,
                fontSize: 16.sp,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

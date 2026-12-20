import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitis/views/components/styles/style.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

const maincolor = Color.fromRGBO(63, 121, 88, 1.0);
const bgdcolor = Color.fromRGBO(249, 249, 249, 1.0);
const columuncolor = Color.fromRGBO(255, 255, 255, 1.0);

class PageStart extends StatefulWidget {
  const PageStart({super.key});

  @override
  State<PageStart> createState() => _PageStartState();
}

class _PageStartState extends State<PageStart> {
  @override
  void initState() {
    super.initState();
    verifierUtilisateur();
  }

  Future<void> verifierUtilisateur() async {
    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return;

    final user = Supabase.instance.client.auth.currentUser;

    if (user != null) {
      // Utilisateur déjà connecté
      Navigator.pushReplacementNamed(context, '/MyScaffoldPagState');
    } else {
      // Utilisateur non connecté
      Navigator.pushReplacementNamed(context, '/Inscription');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppStyle.fdcarteaceuill),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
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
      ),
    );
  }
}

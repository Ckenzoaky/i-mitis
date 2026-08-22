//import 'dart:nativewrappers/_internal/vm/lib/async_patch.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:mitis/views/pages/start/inscription.dart';

const maincolor = Color.fromRGBO(63, 121, 88, 1.0);
const bgdcolor = Color.fromRGBO(249, 249, 249, 1.0);
const columuncolor = Color.fromRGBO(255, 255, 255, 1.0);

class MyLoadingPage extends StatefulWidget {
  const MyLoadingPage({super.key});

  //final String title;

  @override
  State<MyLoadingPage> createState() => _MyLoadingPageState();
}

class _MyLoadingPageState extends State<MyLoadingPage> {
  //COMMEMENT ON AFFICHE L'ANIMATION (3)

  @override
  void initState() {
    super.initState();
    loadAnimation();
  }

  //LA DURE DE L'ANIMATION ET ENSUITE AFFICHER L'ANIMATION POUR DURE DE 3S (2)
  Future<Timer> loadAnimation() async {
    return Timer(const Duration(milliseconds: 5000), onLoaded);
  }

  //CREATION DE LA FONCTION REDIRIGER L'UTILISATEUR A LA PAGE D'INSCRIPTION (1)
  onLoaded() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const Inscription()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffffffff),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [Image.asset("assets/images/logo-degrade-v.f.png")],
          ),
        ),
      ),
    );
  }
}

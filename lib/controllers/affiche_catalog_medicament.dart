/*import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitis/views/components/bot/go_catalog.dart';
import 'package:mitis/views/components/styles/size_config.dart';
import 'package:mitis/views/components/styles/style.dart';

class AfficheCatalogue extends StatefulWidget {
  const AfficheCatalogue({super.key});

  @override
  State<AfficheCatalogue> createState() => _AfficheCatalogueState();
}

class _AfficheCatalogueState extends State<AfficheCatalogue> {
  // mise en place du controller pour le carousel
  // viewport c'est pour la taille de l'image dans le carousel, 1.0 c'est pour que l'image prenne toute la place disponible
  final PageController _pageController = PageController(viewportFraction: 0.90);
  // variable pour suivre la page actuelle du carousel
  // liste des images a afficher dans le carousel
  final List<String> _images = [
    AppStyle.image3,
    AppStyle.image4,
    AppStyle.image5,
  ];
  // le debut de la page qui s'affiche
    int _currentPage = 0;
      // Timer du défilement automatique
  Timer? _autoScrollTimer;
  // mise en place du dispositif pour le defilement 
    @override
  void initState() {
    super.initState();
    _startAutoScroll();
  }
  // Défilement automatique toutes les 4 secondes
  void _startAutoScroll() {
    _autoScrollTimer?.cancel();

    _autoScrollTimer = Timer.periodic(
      const Duration(seconds: 4),
      (timer) {
        if (!_pageController.hasClients) return;

        final nextPage = (_currentPage + 1) % _images.length;

        _pageController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 650),
          curve: Curves.easeInOut,
        );
      },
    );
  }

  @override
  void dispose() {
    _autoScrollTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
      // mise en place du padding pour le conteneur du carousel, on utilise SizeConfig pour que le padding soit responsive et s'adapte à la taille de l'écran
      // definition du conteneur pour le carousel, on utilise un Column pour empiler le carousel et les trois points en dessous
      child: Column(
        children: [
          SizedBox(
            // taille du conteneur (augmentée pour afficher tout le contenu)
            height: 230.h,
            // mise en place du carousel pour faire defiler l'affiche
            child: PageView.builder(
              clipBehavior: Clip.none,
              // controller pour le carousel, on utilise _pageController pour controler le carousel et faire defiler les images
              controller: _pageController,
              itemCount: _images.length,
              //Espacement entre les cartes
              padEnds: true,

              onPageChanged: (index) => setState(() => _currentPage = index),
              itemBuilder: (context, index) {
                return Container(
                  // Espacement entre les cartes
                  padding: EdgeInsets.symmetric(
                    horizontal: 7.w,
                    vertical: 5.h,
                  ),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    border: Border.all(
                      width: 1,
                      color: AppStyle.lightGrey.withValues(alpha: 0.2),
                    ),
                    image: DecorationImage(
                      fit: BoxFit.cover,
                      image: AssetImage(AppStyle.fdcarteaceuill),
                    ),

                    borderRadius: BorderRadius.circular(25.r),
                    boxShadow: [
                      BoxShadow(
                        color: AppStyle.greyText.withValues(alpha: 0.2),
                        blurRadius: 5,
                        offset: Offset(2, 3),
                      ),
                    ],
                  ),
                  //ici on met en place le Stack pour superposer l'image et le texte, on utilise Positioned.fill pour que l'image prenne toute la place disponible et Transform.translate pour deplacer l'image vers la droite
                  clipBehavior: Clip.hardEdge,
                  //mise en place du stack pour supposer
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      //mise en place de l'image
                      Positioned.fill(
                        // mise en place de l'image avec Transform.translate pour deplacer l'image vers la droite
                        //transform translate c'est pour deplacer l'image vers la droite, on utilise SizeConfig pour que le deplacement soit responsive et s'adapte à la taille de l'écran
                        child: Transform.translate(
                          offset: Offset(110.w, 0.h),
                          // mise en place de l'image avec Transform.scale pour agrandir l'image
                          child: Transform.scale(
                            scale: 1.0,
                            child: Image.asset(
                              _images[index],
                              fit: BoxFit.cover,
                              alignment: Alignment.centerLeft,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 20.w,
                          vertical: 10.h,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(
                                    text:
                                        "Actualitées des\nmedicaments \net la santé ",
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleLarge!.copyWith(
                                      fontSize: 22.sp,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xff333333),
                                    ),
                                  ),
                                  TextSpan(
                                    text: "au",
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleLarge!.copyWith(
                                      fontSize: 24.sp,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xffe1ac18),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 5.h),
                            Text(
                              "Gabon",
                              style: Theme.of(
                                context,
                              ).textTheme.titleLarge!.copyWith(
                                fontSize: 24.sp,
                                fontWeight: FontWeight.w500,
                                color: Color(0xffe1ac18),
                              ),
                            ),
                            SizedBox(height: 10.h),
                            SizedBox(
                              child: GoCatalog(text: "Voir plus", onTap: () {}),
                            ),
                            SizedBox(height: 10.h),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          // mise en place de l'espacement entre le conteneur et les trois points
          SizedBox(height: 5.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              _images.length,
              (i) => Container(
                margin: EdgeInsets.symmetric(horizontal: 3.w),
                width: _currentPage == i ? 10.w : 6.w,
                height: _currentPage == i ? 10.w : 6.w,
                decoration: BoxDecoration(
                  color:
                      _currentPage == i
                          ? Color.fromRGBO(118, 170, 70, 1.0)
                          : Colors.grey.shade400,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
*/

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitis/views/components/bot/go_catalog.dart';
import 'package:mitis/views/components/styles/size_config.dart';
import 'package:mitis/views/components/styles/style.dart';

class AfficheCatalogue extends StatefulWidget {
  const AfficheCatalogue({super.key});

  @override
  State<AfficheCatalogue> createState() => _AfficheCatalogueState();
}

class _AfficheCatalogueState extends State<AfficheCatalogue> {
  // Controller du carousel
  final PageController _pageController = PageController(viewportFraction: 1.0);

  // Images du carousel
  final List<String> _images = [
    AppStyle.image3,
    AppStyle.image4,
    AppStyle.image2,
  ];

  int _currentPage = 0;

  // Timer du défilement automatique
  Timer? _autoScrollTimer;

  @override
  void initState() {
    super.initState();
    _startAutoScroll();
  }

  // Défilement automatique toutes les 4 secondes
  void _startAutoScroll() {
    _autoScrollTimer?.cancel();

    _autoScrollTimer = Timer.periodic(const Duration(seconds: 5), (timer) {
      if (!_pageController.hasClients) return;

      final nextPage = (_currentPage + 1) % _images.length;

      _pageController.animateToPage(
        nextPage,
        duration: const Duration(milliseconds: 650),
        curve: Curves.fastOutSlowIn,
      );
    });
  }

  @override
  void dispose() {
    _autoScrollTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Column(
        children: [
          // CAROUSEL
          SizedBox(
            height: 200.h,
            width: double.infinity,
            child: PageView.builder(
              controller: _pageController,
              itemCount: _images.length,
              clipBehavior: Clip.hardEdge,
              padEnds: true,
              // Espacement entre les cartes
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },

              itemBuilder: (context, index) {
                return Padding(
                  // Espace constant entre les cartes
                  padding: EdgeInsets.symmetric(vertical: 5.h),

                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(25.r),

                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,

                        borderRadius: BorderRadius.circular(25.r),
                        boxShadow: [
                          BoxShadow(
                            color: AppStyle.lightGrey.withValues(alpha: 0.5),
                            blurRadius: 2,
                            offset: Offset(1, 2),
                          ),
                        ],
                        border: Border.all(
                          width: 2,
                          color: AppStyle.lightGrey.withValues(alpha: 0.5),
                        ),

                        image: DecorationImage(
                          image: AssetImage(AppStyle.fdcarteaceuill),
                          fit: BoxFit.cover,
                        ),
                      ),

                      child: Stack(
                        fit: StackFit.expand,
                        clipBehavior: Clip.hardEdge,
                        children: [
                          // IMAGE A DROITE
                          Positioned(
                            right: -50,
                            top: 0,
                            bottom: 0,
                            width: MediaQuery.of(context).size.width * 0.65,
                            child: Image.asset(
                              _images[index],

                              // L'image est entièrement visible
                              fit: BoxFit.cover,

                              alignment: Alignment.centerRight,
                            ),
                          ),
                          // mise en place du texte a gauche de l'image
                          // TEXTE A GAUCHE
                          // position du texte
                          Positioned(
                            left: 20.w,
                            top: 0,
                            bottom: 0,
                            width: MediaQuery.of(context).size.width * 0.48,
                            // alignement du texte
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              //mise en place du texte avec la taille et couleur
                              children: [
                                Text.rich(
                                  TextSpan(
                                    children: [
                                      TextSpan(
                                        text:
                                            "Actualités des\nmédicaments\net la santé ",
                                        style: Theme.of(
                                          context,
                                        ).textTheme.titleLarge!.copyWith(
                                          fontSize: 20.sp,
                                          fontWeight: FontWeight.w700,
                                          color: AppStyle.blackText,
                                          height: 1,
                                        ),
                                      ),

                                      TextSpan(
                                        text: "au",
                                        style: Theme.of(
                                          context,
                                        ).textTheme.titleLarge!.copyWith(
                                          fontSize: 20.sp,
                                          fontWeight: FontWeight.w700,
                                          color: AppStyle.degradeIconesAccents,

                                          height: 1,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                Text(
                                  "Gabon",
                                  style: Theme.of(
                                    context,
                                  ).textTheme.titleLarge!.copyWith(
                                    fontSize: 24.sp,
                                    fontWeight: FontWeight.w800,
                                    color: AppStyle.textesImportantIcones,
                                    height: 1,
                                  ),
                                ),
                                SizedBox(height: 7.h),
                                Text(
                                  'votre sante, notre priorite',
                                  style: Theme.of(
                                    context,
                                  ).textTheme.titleSmall!.copyWith(
                                    fontSize: 11.sp,
                                    fontWeight: FontWeight.w600,
                                    color: AppStyle.blackText,
                                    height: 1,
                                  ),
                                ),

                                SizedBox(height: 10.h),

                                GoCatalog(text: "Voir plus", onTap: () {}),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          SizedBox(height: 7.h),

          // INDICATEURS DU CAROUSEL
          Row(
            mainAxisAlignment: MainAxisAlignment.center,

            children: List.generate(
              _images.length,

              (i) => AnimatedContainer(
                duration: const Duration(milliseconds: 300),

                margin: EdgeInsets.symmetric(horizontal: 3.w),

                width: _currentPage == i ? 10.w : 6.w,
                height: _currentPage == i ? 10.w : 6.w,

                decoration: BoxDecoration(
                  color:
                      _currentPage == i
                          ? const Color.fromRGBO(118, 170, 70, 1.0)
                          : Colors.grey.shade400,

                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

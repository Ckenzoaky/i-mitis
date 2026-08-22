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
  final PageController _pageController = PageController(viewportFraction: 1.0);
  // variable pour suivre la page actuelle du carousel
  int _currentPage = 1;
  // liste des images a afficher dans le carousel
  final List<String> _images = [
    AppStyle.image3,
    AppStyle.image4,
    AppStyle.image5,
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Padding(
      // mise en place du padding pour le conteneur du carousel, on utilise SizeConfig pour que le padding soit responsive et s'adapte à la taille de l'écran
      padding: EdgeInsets.symmetric(
        vertical: SizeConfig.blockSizeVertical! * 1,
      ),
      // definition du conteneur pour le carousel, on utilise un Column pour empiler le carousel et les trois points en dessous
      child: Column(
        children: [
          SizedBox(
            // taille du conteneur (augmentée pour afficher tout le contenu)
            height: 260.h,
            // mise en place du carousel pour faire defiler l'affiche
            child: PageView.builder(
              // controller pour le carousel, on utilise _pageController pour controler le carousel et faire defiler les images
              controller: _pageController,
              itemCount: _images.length,
              onPageChanged: (index) => setState(() => _currentPage = index),
              itemBuilder: (context, index) {
                return Container(
                  margin: EdgeInsets.fromLTRB(0, 0, 10.w, 10.h),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Color(0xf4f6f6ff),
                    borderRadius: BorderRadius.circular(15.0.r),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.shade400,
                        blurRadius: 5,
                        offset: Offset(2, 5),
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
                          offset: Offset(120.w, 0.h),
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
                          vertical: 20.h,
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
                                        "Recherche des\nmedicaments \nrapide ",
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
                              child: GoCatalog(
                                text: "Voir les catalogues",
                                onTap: () {},
                              ),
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

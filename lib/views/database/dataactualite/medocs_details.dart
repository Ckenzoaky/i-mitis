import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mitis/views/components/styles/style.dart';
import 'package:mitis/views/database/datamedocs/infos_medocs.dart';

class MedocsDetailss extends StatefulWidget {
  final InfosMedocs infosmedoc;
  const MedocsDetailss({super.key, required this.infosmedoc});

  @override
  State<MedocsDetailss> createState() => _MedocsDetailssState();
}

class _MedocsDetailssState extends State<MedocsDetailss> {
  late PageController _pageController;
  static const Color vert = Color.fromRGBO(118, 170, 70, 1.0);
  //couleur à l'interrieure des cartes
  static const Color colorcarte = Color.fromARGB(137, 229, 242, 222);

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  // ICI ON VA JUSTE APPELER LES STRINGS DEJA DEFINIE DANS LA CLASS CATALOGUE POUR
  //AFFICHER LES INFORMATIONS DES MEDICAMENTS DANS LA PAGE DETAIL DES MEDICAMENTS
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color((0xffffffff)),
      appBar: AppBar(
        title: Text(
          "Detail Medicament",
          style: Theme.of(context).textTheme.titleLarge!.copyWith(
            fontSize: 20.sp,
            color: vert,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Center(
            child: Icon(Icons.arrow_back_ios, color: vert, size: 28.sp),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        backgroundColor: Color(0xffffffff),
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.only(top: 30.h, left: 10.w, right: 10.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 170.h,
                child: PageView(
                  controller: _pageController,
                  children: [Image.asset(widget.infosmedoc.image)],
                ),
              ),
              SizedBox(height: 30.h),
              //Mise en page des informations sur les medecins
              SizedBox(
                width: double.infinity,
                child: Text(
                  //affichage du nom des medecins,
                  widget.infosmedoc.name,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 22.sp,
                  ),
                ),
              ),
              SizedBox(height: 30.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: Text(
                  'Localisation',
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 20.sp,
                  ),
                ),
              ),
              SizedBox(height: 5.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: Text(
                  //affichage du nom du medicament,
                  widget.infosmedoc.localisation,
                  textAlign: TextAlign.justify,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 20.sp,
                    height: 1.h,
                    color: Colors.grey.shade600,
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: Text(
                  'Prise du medicament',
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 20.sp,
                  ),
                ),
              ),
              SizedBox(height: 10.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: Text(
                  //affichage du nom des medecins,
                  widget.infosmedoc.description,
                  textAlign: TextAlign.justify,
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 18.sp,
                    height: 1.h,
                    color: Colors.grey.shade600,
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: Text(
                  'Description du medicament',
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 20.sp,
                  ),
                ),
              ),
              SizedBox(height: 10.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: Text(
                  //affichage de la description du medicament,
                  widget.infosmedoc.names,
                  textAlign: TextAlign.justify,
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 18.sp,
                    height: 1.h,
                    color: Colors.grey.shade600,
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: Text(
                  'Prix',
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 20.sp,
                  ),
                ),
              ),
              SizedBox(height: 5.h),
              //Mise en page de la specialisation
              //Description des specialisations du medecin
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: Text(
                  widget.infosmedoc.price,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 18.sp,
                    color: const Color.fromRGBO(118, 170, 70, 1.0),
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: Text(
                  'Statut',
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 20.sp,
                  ),
                ),
              ),
              SizedBox(height: 5.h),
              //Mise en page de la specialisation
              //Description des specialisations du medecin
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: Text(
                  widget.infosmedoc.statut,
                  textAlign: TextAlign.justify,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 18.sp,
                    color: const Color.fromRGBO(118, 170, 70, 1.0),
                    height: 0.9.h,
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: Text(
                  'Source',
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 20.sp,
                  ),
                ),
              ),
              SizedBox(height: 5.h),
              //Mise en page de la specialisation
              //Description des specialisations du medecin
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: Text(
                  widget.infosmedoc.source ?? '',
                  textAlign: TextAlign.justify,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 18.sp,
                    color: const Color.fromRGBO(118, 170, 70, 1.0),
                    height: 0.9.h,
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: Text(
                  'Contactez-nous',
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 20.sp,
                  ),
                ),
              ),
              SizedBox(height: 5.h),
              //Mise en page de la specialisation
              //Description des specialisations du medecin
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: Text(
                  widget.infosmedoc.details ?? '',
                  textAlign: TextAlign.justify,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 18.sp,
                    color: const Color.fromRGBO(118, 170, 70, 1.0),
                    height: 0.9.h,
                  ),
                ),
              ),
              SizedBox(height: 30.h),
            ],
          ),
        ),
      ),
    );
  }
}

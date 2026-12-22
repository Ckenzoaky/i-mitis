import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppStyle.bdgcartemedoc),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          systemOverlayStyle: const SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: Brightness.dark,
            statusBarBrightness: Brightness.light,
          ),
          title: Text(
            "Detail Medicament",
            style: Theme.of(context).textTheme.titleLarge!.copyWith(
              fontSize: 20.sp,
              color: AppStyle.titrePrincipalElements,
              fontWeight: FontWeight.w700,
            ),
          ),
          centerTitle: true,
          leading: IconButton(
            // icone retour
            // conteneur du bouton
            icon: Container(
              height: 28.h,
              width: 34.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(13.r),
                boxShadow: [
                  BoxShadow(
                    color: AppStyle.greyText.withValues(alpha: 0.15),
                    blurRadius: 6,
                    offset: Offset(1, 1),
                  ),
                ],
                color: AppStyle.background,
              ),
              child: Padding(
                padding: EdgeInsets.only(left: 10.w),
                child: Icon(
                  Icons.arrow_back_ios,
                  color: AppStyle.textesImportantIcones,
                  size: 20.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.only(top: 10.h),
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
      ),
    );
  }
}

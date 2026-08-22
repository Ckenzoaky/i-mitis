import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mitis/views/components/styles/style.dart';
import 'package:mitis/views/database/datapharmacie/pharma_loca.dart';

class LocalisationPharmacie extends StatefulWidget {
  final LocalisationPharmacy localisationpharmacy;
  const LocalisationPharmacie({super.key, required this.localisationpharmacy});

  @override
  State<LocalisationPharmacie> createState() => _LocalisationPharmacieState();
}

const maincolor = Color.fromRGBO(63, 121, 88, 1.0);
const bgdcolor = Color(0xffFFFFFF);
const columuncolor = Color.fromRGBO(255, 255, 255, 1.0);

class _LocalisationPharmacieState extends State<LocalisationPharmacie> {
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
  //AFFICHER LES INFORMATIONS DES MEDECINS
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: Text(
          "Detail Pharmacie",
          style: GoogleFonts.nunito(
            color: Colors.black,
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Center(
            child: SvgPicture.asset(AppStyle.backIcon, height: 50.h),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        backgroundColor: Colors.grey.shade100,
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.only(top: 30.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 170.h,
                child: PageView(
                  controller: _pageController,
                  children: [Image.asset(widget.localisationpharmacy.image)],
                ),
              ),
              SizedBox(height: 30.h),
              //Mise en page des informations sur les medecins
              Center(
                child: Text(
                  //affichage du nom des medecins,
                  widget.localisationpharmacy.name,
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 20.sp,
                  ),
                ),
              ),
              SizedBox(height: 30.h),
              Padding(
                padding: EdgeInsets.only(left: 15.w),
                child: Text(
                  'Localisation',
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 20.sp,
                  ),
                ),
              ),
              SizedBox(height: 5.h),
              Padding(
                padding: EdgeInsets.only(left: 15.w, right: 15.w),
                child: Text(
                  //affichage du nom des medecins,
                  widget.localisationpharmacy.localisation,
                  textAlign: TextAlign.justify,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 18.sp,
                    height: 1.5.h,
                    color: Colors.grey.shade600,
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              Padding(
                padding: EdgeInsets.only(left: 15.w),
                child: Text(
                  'Description',
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 20.sp,
                  ),
                ),
              ),
              SizedBox(height: 5.h),
              Padding(
                padding: EdgeInsets.only(left: 15.w, right: 15.w),
                child: Text(
                  //affichage du nom des medecins,
                  widget.localisationpharmacy.description,
                  textAlign: TextAlign.justify,
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 18.sp,
                    height: 1.5.h,
                    color: Colors.grey.shade600,
                  ),
                ),
              ),
              //Mise en page de la specialisation
              //Description des specialisations du medecin
              //Mise en page du texte sur les medecins
              //infomation sur la specialite du medecin
              //Epacement entre le titre du medecin et les information sur les medecins
              //Epacement entre le titre du medecin et les information sur les medecins
            ],
          ),
        ),
      ),

      //BOUTONS EN FORME BOTTOM BAR A REUTULISER

      /* bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
        color: Color(0xffFFFFFF),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              margin: EdgeInsets.fromLTRB(0.h, 2.h, 5.h, 20.h),
              height: 42.h,
              width: 320.w,
              child: Flexible(
                child: ElevatedButton.icon(
                  onPressed:
                      () => Navigator.pushNamed(context, '/MyDiscussionPage'),
                  //icon: Icon(Icons.bus),
                  label: Text(
                    'Discuter',
                    style: Theme.of(context).textTheme.titleLarge!.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: 18.sp,
                      color: Color(0xffFFFFFF),
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xff107838),
                    //padding: EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25.0.r),
                    ),
                  ),
                ),
              ),
            ),
            //SizedBox(width: 1.w),
            /*Expanded(
              child: Container(
                margin: EdgeInsets.fromLTRB(0.h, 2.h, 0.h, 30.h),
                height: 50.h,
                width: 200.w,
                child: ElevatedButton(
                  onPressed: () => Navigator.pushNamed(context, '/call_page'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25.0.r),
                    ),
                    padding: EdgeInsets.zero,
                  ),
                  child: Center(
                    child: Icon(Icons.call, color: Colors.white, size: 25.w),
                  ),
                  //padding: EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),*/
          ],
        ),
      ),*/
    );
  }
}

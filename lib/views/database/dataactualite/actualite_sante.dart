import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mitis/views/database/dataactualite/infos_sante.dart';

class ActualiteSante extends StatefulWidget {
  final InfosSante infosSante;
  const ActualiteSante({super.key, required this.infosSante});

  @override
  State<ActualiteSante> createState() => _ActualiteSanteState();
}

const maincolor = Color.fromRGBO(63, 121, 88, 1.0);
const bgdcolor = Color(0xffFFFFFF);
const columuncolor = Color.fromRGBO(255, 255, 255, 1.0);

class _ActualiteSanteState extends State<ActualiteSante> {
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
      backgroundColor: Color((0xffffffff)),
      appBar: AppBar(
        title: Text(
          "Actualite sante",
          style: GoogleFonts.nunito(
            color: Colors.black54,
            fontSize: 20.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black, size: 24.sp),
          onPressed: () => Navigator.pushNamed(context, '/MyScaffoldPagState'),
        ),
        backgroundColor: bgdcolor,
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.only(top: 5.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 170.h,
                child: PageView(
                  controller: _pageController,
                  children: [Image.asset(widget.infosSante.image)],
                ),
              ),
              SizedBox(height: 15.h),
              //Mise en page des informations sur les medecins
              Center(
                child: Text(
                  //affichage du nom des medecins,
                  widget.infosSante.name,
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 20.sp,
                  ),
                ),
              ),
              SizedBox(height: 10.h),
              Padding(
                padding: EdgeInsets.only(left: 15.w),
                child: Text(
                  'News des news',
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 20.sp,
                  ),
                ),
              ),
              SizedBox(height: 10.h),
              //Mise en page de la specialisation
              //Description des specialisations du medecin
              Padding(
                padding: EdgeInsets.only(left: 15.w, right: 15.w),
                child: Text(
                  widget.infosSante.description,
                  textAlign: TextAlign.justify,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: 18.sp,
                    color: Colors.grey.shade600,
                    height: 1.h,
                  ),
                ),
              ),
              //Mise en page du texte sur les medecins
              SizedBox(height: 10.h),
              //infomation sur le medecin par rapport a son lieu de travail
              Padding(
                padding: EdgeInsets.only(left: 15.w),
                child: Text(
                  widget.infosSante.source,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 16.sp,
                    color: Color(0xff107838),
                  ),
                ),
              ),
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

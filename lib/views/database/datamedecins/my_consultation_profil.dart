import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mitis/views/components/bot/my_bottom_contact.dart';
import 'package:mitis/views/components/styles/style.dart';
import 'package:mitis/views/database/datamedecins/list_medecin.dart';
import 'package:url_launcher/url_launcher.dart';

class MyConsultationProfil extends StatefulWidget {
  final Medecin medecin;
  const MyConsultationProfil({super.key, required this.medecin});

  @override
  State<MyConsultationProfil> createState() => _MyConsultationProfilState();
}

const maincolor = Color.fromRGBO(63, 121, 88, 1.0);
const bgdcolor = Color(0xffFFFFFF);
const columuncolor = Color.fromRGBO(255, 255, 255, 1.0);

class _MyConsultationProfilState extends State<MyConsultationProfil> {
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

  Future<void> appelerMedecin() async {
    String numero = widget.medecin.contact.trim();

    if (numero.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Le numéro de téléphone n'est pas disponible."),
        ),
      );
      return;
    }

    final Uri telephone = Uri(scheme: 'tel', path: numero);

    try {
      final bool ouvert = await launchUrl(
        telephone,
        mode: LaunchMode.externalApplication,
      );

      if (!ouvert && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Impossible d'ouvrir le composeur téléphonique."),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Erreur : $e")));
    }
  }

  // ICI ON VA JUSTE APPELER LES STRINGS DEJA DEFINIE DANS LA CLASS CATALOGUE POUR
  //AFFICHER LES INFORMATIONS DES MEDECINS
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color((0xffffffff)),
      appBar: AppBar(
        title: Text(
          "Consultation online",
          style: Theme.of(context).textTheme.titleMedium!.copyWith(
            fontWeight: FontWeight.w600,
            fontSize: 20.sp,
            color: vert,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: vert, size: 28.sp),
          onPressed: () => Navigator.pushNamed(context, '/MyScaffoldPagState'),
        ),
        backgroundColor: Color((0xffffffff)),
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.only(top: 5.h, left: 15.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                // taille du conteneur de l'image
                height: 170.h,
                child: PageView(
                  // controller pour l'affichage
                  controller: _pageController,
                  children: [Image.asset(widget.medecin.image)],
                ),
              ),
              SizedBox(height: 15.h),
              //Mise en page des informations sur les medecins
              Center(
                child: Text(
                  //affichage du nom des medecins,
                  widget.medecin.name,
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 20.sp,
                  ),
                ),
              ),
              SizedBox(height: 15.h),
              Text(
                'Spécialité Médicale',
                style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 20.sp,
                ),
              ),
              SizedBox(height: 1.h),
              //Mise en page de la specialisation
              //Description des specialisations du medecin
              Text(
                widget.medecin.description,
                style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                  fontWeight: FontWeight.w500,
                  fontSize: 18.sp,
                  color: Colors.grey.shade600,
                ),
              ),
              //Mise en page du texte sur les medecins
              SizedBox(height: 10.h),
              //infomation sur le medecin par rapport a son lieu de travail
              Text(
                'Lieu de fonction',
                style: Theme.of(context).textTheme.titleLarge!.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 20.sp,
                ),
              ),
              //Epacement entre le titre du medecin et les information sur les medecins
              SizedBox(height: 5.h),
              //infomation sur la specialite du medecin
              Text(
                widget.medecin.detailshomeswork,
                style: Theme.of(context).textTheme.titleMedium!.copyWith(
                  fontWeight: FontWeight.w500,
                  fontSize: 18.sp,
                  color: Colors.grey.shade600,
                ),
              ),
              SizedBox(height: 10.h),
              Text(
                'Consultation',
                style: Theme.of(context).textTheme.titleLarge!.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 20.sp,
                ),
              ),
              //Epacement entre le titre du medecin et les information sur les medecins
              SizedBox(height: 1.h),
              //infomation sur la specialite du medecin
              Text(
                widget.medecin.consultation,
                style: Theme.of(context).textTheme.titleMedium!.copyWith(
                  fontWeight: FontWeight.w500,
                  fontSize: 16.sp,
                  color: Colors.grey.shade600,
                ),
              ),
              SizedBox(height: 10.h),
              Text(
                'Statut',
                style: Theme.of(context).textTheme.titleLarge!.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 20.sp,
                ),
              ),
              //Epacement entre le titre du medecin et les information sur les medecins
              SizedBox(height: 1.h),
              //infomation sur la specialite du medecin
              Text(
                widget.medecin.statut,
                style: Theme.of(context).textTheme.titleMedium!.copyWith(
                  fontWeight: FontWeight.w500,
                  fontSize: 18.sp,
                  color: Colors.grey.shade600,
                ),
              ),

              SizedBox(height: 15.h),
              Center(
                child: MyBottomSpeak(text: 'Appeler', onTap: appelerMedecin),
              ),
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

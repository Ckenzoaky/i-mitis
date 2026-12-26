import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitis/views/components/styles/style.dart';
import 'package:mitis/views/pages/accueil.dart';
import 'package:mitis/views/pages/list_pharmacie_api.dart';
import 'package:mitis/views/pages/mapville.dart';
import 'package:mitis/views/pages/medicament_assurance.dart';
import 'package:mitis/views/pages/aide_medecin.dart';

class MyScaffoldPagState extends StatefulWidget {
  const MyScaffoldPagState({super.key});

  @override
  State<MyScaffoldPagState> createState() => __MyScaffoldPagStateState();
}

class __MyScaffoldPagStateState extends State<MyScaffoldPagState> {
  final List<Widget> _pages = [
    const HomePage(),
    const ListeTestPharmacie(),
    const CartePharmacies(),
    const MedicamentAssurance(),
    const AideMedecin(),
  ];

  int index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
  extendBody: true, // IMPORTANT
  backgroundColor: Colors.transparent,
  body: _pages[index],
  bottomNavigationBar: Container(
    decoration: BoxDecoration(
      color: AppStyle.white,
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(28.r),
        topRight: Radius.circular(28.r),
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.08),
          blurRadius: 12,
          offset: const Offset(0, -3),
        ),
      ],
    ),
    child: ClipRRect(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(28.r),
      ),
      child: NavigationBarTheme(
        data: NavigationBarThemeData(
          backgroundColor: Colors.transparent,
          indicatorColor: AppStyle.white,
          labelTextStyle: WidgetStateProperty.all(
            TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              color: AppStyle.degradeIconesAccents,
            ),
          ),
        ),
        child: NavigationBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          surfaceTintColor: Colors.transparent,
          height: 60.h,
          labelBehavior:
              NavigationDestinationLabelBehavior.onlyShowSelected,
          selectedIndex: index,
            animationDuration: Duration(seconds: 2),
            onDestinationSelected:
                (index) => setState(() => this.index = index),
            destinations: [
              // mise en place de la barre de navigation en bas
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: NavigationDestination(
                  icon: Icon(
                    Icons.home_outlined,
                    color: AppStyle.greyText,
                    size: 26.sp,
                  ),
                  selectedIcon: Container(
                    height: 32.h,
                    width: 60.w,
                    decoration: BoxDecoration(
                      color: AppStyle.lightGrey.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(15.r),
                    ),
                    child: Icon(
                      Icons.home,
                      color: AppStyle.textesImportantIcones,
                      size: 28.sp,
                    ),
                  ),
                  label: 'Home',
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: NavigationDestination(
                  icon: Icon(
                    Icons.local_pharmacy_outlined,
                    color: Colors.black54,
                    size: 26.sp,
                  ),
                  selectedIcon: Container(
                    height: 32.h,
                    width: 60.w,
                    decoration: BoxDecoration(
                      color: AppStyle.lightGrey.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(15.r),
                    ),
                    child: Icon(
                      Icons.local_pharmacy,
                      color: AppStyle.textesImportantIcones,
                      size: 28.sp,
                    ),
                  ),
                  label: 'Proche',
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: NavigationDestination(
                  icon: Icon(
                    Icons.map_outlined,
                    color: Colors.black54,
                    size: 26.sp,
                  ),
                  selectedIcon: Container(
                    height: 32.h,
                    width: 60.w,
                    decoration: BoxDecoration(
                      color: AppStyle.lightGrey.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(15.r),
                    ),
                    child: Icon(
                      Icons.map,
                      color: AppStyle.textesImportantIcones,
                      size: 28.sp,
                    ),
                  ),
                  label: 'Carte',
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: NavigationDestination(
                  icon: Icon(
                    Icons.medical_services_outlined,
                    color: AppStyle.greyText,
                    size: 26.sp,
                  ),
                  selectedIcon: Container(
                    height: 32.h,
                    width: 60.w,
                    decoration: BoxDecoration(
                      color: AppStyle.lightGrey.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(15.r),
                    ),
                    child: Icon(
                      Icons.medical_services_rounded,
                      color: AppStyle.textesImportantIcones,
                      size: 28.sp,
                    ),
                  ),
                  label: 'Médocs',
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: NavigationDestination(
                  icon: Icon(
                    Icons.health_and_safety_outlined,
                    color: Colors.black54,
                    size: 26.sp,
                  ),
                  selectedIcon: Container(
                    height: 32.h,
                    width: 60.w,
                    decoration: BoxDecoration(
                      color: AppStyle.lightGrey.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(15.r),
                    ),
                    child: Icon(
                      Icons.health_and_safety,
                      color: AppStyle.textesImportantIcones,
                      size: 28.sp,
                    ),
                  ),
                  label: 'Aide',
                ),
              ),
            ],
          ),
        ),
      ),
      ),
    );
  }
}

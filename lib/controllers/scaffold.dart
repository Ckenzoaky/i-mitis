import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitis/views/database/activitespharma/liste_pharmacies.dart';
import 'package:mitis/views/database/activitespharma/test_list_filtre.dart';
import 'package:mitis/views/pages/accueil.dart';
import 'package:mitis/views/pages/consultation.dart';
import 'package:mitis/views/pages/mapville.dart';
import 'package:mitis/views/pages/mon_activite.dart';
import 'package:mitis/views/pages/pharmacies.dart';

class MyScaffoldPagState extends StatefulWidget {
  const MyScaffoldPagState({super.key});

  @override
  State<MyScaffoldPagState> createState() => __MyScaffoldPagStateState();
}

class __MyScaffoldPagStateState extends State<MyScaffoldPagState> {
  final List<Widget> _pages = [
    const HomePage(),
    const ListeTestPharmacie(),
    const ListeTestPharmacie(),
    const SearchParmacies(),
    const Consultation(),
  ];

  int index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[index],
      bottomNavigationBar: NavigationBarTheme(
        data: NavigationBarThemeData(
          indicatorColor: Color(0xffffffff),
          labelTextStyle: WidgetStateProperty.all(
            TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              color: const Color.fromRGBO(118, 170, 70, 1.0),
            ),
          ),
        ),
        child: NavigationBar(
          height: 50.h,
          labelBehavior: NavigationDestinationLabelBehavior.onlyShowSelected,
          backgroundColor: Color(0xffffffff),
          selectedIndex: index,
          animationDuration: Duration(seconds: 2),
          onDestinationSelected: (index) => setState(() => this.index = index),
          destinations: [
            // mise en place de la barre de navigation en bas
            NavigationDestination(
              icon: Icon(Icons.home, color: Colors.black54, size: 26.sp),
              selectedIcon: Icon(
                Icons.home_outlined,
                color: const Color.fromRGBO(118, 170, 70, 1.0),
                size: 28.sp,
              ),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(
                Icons.local_pharmacy_outlined,
                color: Colors.black54,
                size: 26.sp,
              ),
              selectedIcon: Icon(
                Icons.local_pharmacy,
                color: const Color.fromRGBO(118, 170, 70, 1.0),
                size: 28.sp,
              ),
              label: 'Proche',
            ),
            NavigationDestination(
              icon: Icon(
                Icons.map_outlined,
                color: Colors.black54,
                size: 26.sp,
              ),
              selectedIcon: Icon(
                Icons.map,
                color: const Color.fromRGBO(118, 170, 70, 1.0),
                size: 28.sp,
              ),
              label: 'Carte',
            ),
            NavigationDestination(
              icon: Icon(
                Icons.local_pharmacy_outlined,
                color: Colors.black54,
                size: 26.sp,
              ),
              selectedIcon: Icon(
                Icons.local_pharmacy,
                color: const Color.fromRGBO(118, 170, 70, 1.0),
                size: 28.sp,
              ),
              label: 'en cours',
            ),
            NavigationDestination(
              icon: Icon(
                Icons.medical_services_outlined,
                color: Colors.black54,
                size: 26.sp,
              ),
              selectedIcon: Icon(
                Icons.medical_information,
                color: const Color.fromRGBO(118, 170, 70, 1.0),
                size: 28.sp,
              ),
              label: 'Aide',
            ),
          ],
        ),
      ),
    );
  }
}

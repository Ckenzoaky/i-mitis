import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppStyle {
  //App Images
  static const String mitislogo = "assets/images/mitis_logo_transparent.png";
  static const String profile = "assets/images/chris.jpg";
  static const String image1 = "assets/icons/notification-12-svgrepo-com.svg";
  static const String image2 = "assets/images/doctor_accueil.png";
  static const String image3 =
      "assets/images/chariotmedoc-removebg-preview.png";
  static const String image4 = "assets/images/doctor_accueil.png";
  static const String image5 = "assets/images/chario-removebg-preview.png";

  /// App Icons

  static const String searchIcon =
      "assets/icons/search-right-1505-svgrepo-com.svg";
  static const String backIcon = "assets/icons/arrow-left-svgrepo-com.svg";
  static const String starIcon = "assets/icons/star-1-svgrepo-com.svg";
  static const String notificationIcon =
      "assets/icons/bell-svgrepo-com (3).svg";
  static const String noNotificationIcon =
      "assets/icons/bell-disabled-svgrepo-com.svg";
  static const String panierIcon = "assets/icons/basket-svgrepo-com.svg";
  static const String locationIcon = "assets/icons/logomitis.png";

  // App Colors.

  static const primarySwatch = Color(0xff1C6BA4);
  static const inputFillColor = Color(0xffFFFFFF);
  static const inputFillColor2 = Color.fromARGB(192, 218, 250, 231);

  // App Theme Data...

  static ThemeData? theme = ThemeData(
    textTheme: GoogleFonts.nunitoSansTextTheme().apply(
      bodyColor: const Color(0xff0E1012),
      displayColor: const Color(0xff0E1012),
    ),
  );
}

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppStyle {
  //App Images
  static const String mitislogo =
      "assets/images/mitis-fav-icone-simple-v.f.png";
  static const String profile = "assets/images/Kenzo.png";
  static const String image1 = "assets/icons/notification-12-svgrepo-com.svg";
  static const String image2 = "assets/images/doctor_accueil.png";
  static const String image3 = "assets/images/doctor_accueil.png";
  static const String image4 = "assets/images/imagemitis.png";
  static const String image5 = "assets/images/chario-removebg-preview.png";

  /// App Icons
  static const String imagepharma = 'assets/images/pharmacie.png';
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
  // background genere par ia
  static const String backmedoc = "assets/images/backmedoc.png";
  static const String bdgcartemedoc = "assets/images/backgroundmedicament.png";
  static const String bgdProfil = "assets/images/backgroundprofilmitis.png";
  static const String bgdMitis = "assets/images/background mitis.png";
  static const String bgdMitis2 = "assets/images/backgroundmitis .png";
  static const String fdcarteaceuill =
      "assets/images/Fond abstrait aux courbes vert menthe.png";

  // App Colors.
  static const boutonElementsActifs = Color(0xFF769E3D);
  static const degradeIconesAccents = Color(0xFF8AC033);
  static const textesImportantIcones = Color(0xFF56931A);
  static const titrePrincipalElements = Color(0xFF1C3C0F);
  // couleur doux secondaire
  static const fondDesIconesCartes = Color(0xFFD7EABC);
  static const fondDouxZoneSecondaire = Color(0xFFEDFCE2);

  // Couleurs neutres texte
  static const white = Color(0xFFFFFFFF);
  static const background = Color(0xFFF8F8F8);
  static const lightGrey = Color(0xFFF0F3EE);
  static const greyText = Color(0xFF606060);
  static const blackText = Color(0xFF1C1C1C);

  // Dégradé MITIS
  static const greenGradient = LinearGradient(
    colors: [textesImportantIcones, degradeIconesAccents, fondDesIconesCartes],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  //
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

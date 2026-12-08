import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitis/controllers/discuter_appel.dart';
import 'package:mitis/controllers/scaffold.dart';
import 'package:mitis/views/database/activitespharma/liste_pharmacies.dart';
import 'package:mitis/views/database/dataactualite/medocs_details.dart';
import 'package:mitis/views/pages/aide_medecin.dart';
import 'package:mitis/views/pages/mapville.dart';
import 'package:mitis/views/pages/mon_activite.dart';
import 'package:mitis/views/pages/start/loading_page.dart';
import 'package:mitis/views/pages/start/page_start.dart';
import 'package:mitis/views/database/dataactualite/actualite_sante.dart';
import 'package:mitis/views/database/dataactualite/infos_sante.dart';
import 'package:mitis/views/database/datamedecins/list_medecin.dart';
import 'package:mitis/views/database/datamedecins/my_consultation_profil.dart';
import 'package:mitis/views/database/datamedocs/infos_medocs.dart';
import 'package:mitis/views/database/datamedocs/medocs_details.dart';
import 'package:mitis/views/database/datapharmacie/localisation_details.dart';
import 'package:mitis/views/database/datapharmacie/pharma_loca.dart';
import 'package:mitis/views/pages/consultation.dart';
import 'package:mitis/views/pages/secondepages/localisation.dart';
import 'package:mitis/views/pages/secondepages/searchpharmacy.dart';
import 'package:mitis/views/pages/secondepages/searchregion.dart';
import 'package:mitis/views/pages/secondepages/utilisateur.dart';
import 'views/pages/start/inscription.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp(
          theme: ThemeData(useMaterial3: true),
          debugShowCheckedModeBanner: false,
          home: MyLoadingPage(),
          routes: {
            '/MyScaffoldPagState': (context) => MyScaffoldPagState(),
            '/Consultation': (context) => Consultation(),
            '/MyLocalisation': (context) => MyLocalisation(),
            '/Inscription': (context) => Inscription(),
            '/Utilisateur': (context) => Utilisateur(),
            '/MyDiscussionPage': (context) => MyDiscussionPage(),
            '/PageStart': (context) => PageStart(),
            '/AideMedecin': (context) => AideMedecin(),
            '/CartePharmacies': (context) => CartePharmacies(),
            '/ListePharmacies': (context) => ListePharmacies(),
            '/SearchRegion': (context) => SearchRegion(),
            '/Pharmacy': (context) => Pharmacy(),
            '/my_consultation_profil': (context) {
              return MyConsultationProfil(
                medecin: ModalRoute.of(context)!.settings.arguments as Medecin,
              );
            },
            '/ActualiteSante': (context) {
              return ActualiteSante(
                infosSante:
                    ModalRoute.of(context)!.settings.arguments as InfosSante,
              );
            },
            '/MedocsDetails': (context) {
              return MedocsDetails(
                infosmedoc:
                    ModalRoute.of(context)!.settings.arguments as InfosMedocs,
              );
            },
            '/MedocsDetailss': (context) {
              return MedocsDetailss(
                infosmedoc:
                    ModalRoute.of(context)!.settings.arguments as InfosMedocs,
              );
            },
            '/LocalisationPharmacie': (context) {
              return LocalisationPharmacie(
                localisationpharmacy:
                    ModalRoute.of(context)!.settings.arguments
                        as LocalisationPharmacy,
              );
            },
          },
        );
      },
    );
  }
}

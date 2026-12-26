import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geolocator/geolocator.dart';
import 'package:mitis/controllers/pharmacie/pharmacie_card.dart';
import 'package:mitis/controllers/pharmacie/pharmacie_skeleton.dart.dart';
import 'package:mitis/controllers/pharmacie/pharmacie_tabbar.dart';
import 'package:mitis/views/components/styles/style.dart';
import 'package:mitis/views/database/activitespharma/pharmacie_service.dart';

class ListeTestPharmacie extends StatefulWidget {
  const ListeTestPharmacie({super.key});

  @override
  State<ListeTestPharmacie> createState() => _ListeTestPharmacieState();
}

class _ListeTestPharmacieState extends State<ListeTestPharmacie>
    with SingleTickerProviderStateMixin {
  final PharmacieService service = PharmacieService();

  late Future<List<Map<String, dynamic>>> pharmacies;
  late TabController tabController;

  Position? maPosition;

  @override
  void initState() {
    super.initState();

    tabController = TabController(length: 4, vsync: this);

    pharmacies = service.getPharmacies();

    recupererPosition();
  }

  // Actualiser les pharmacies
  void _actualiser() {
    setState(() {
      pharmacies = service.getPharmacies();
    });
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  // Récupération de la position GPS
  Future<void> recupererPosition() async {
    try {
      bool serviceActif = await Geolocator.isLocationServiceEnabled();

      if (!serviceActif) return;

      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        return;
      }

      Position position = await Geolocator.getCurrentPosition();

      if (!mounted) return;

      setState(() {
        maPosition = position;
      });
    } catch (e) {
      debugPrint('Erreur GPS : $e');
    }
  }

  // Calcul de la distance en kilomètres
  double distancePharmacie(Map<String, dynamic> pharmacie) {
    if (maPosition == null ||
        pharmacie['latitude'] == null ||
        pharmacie['longitude'] == null) {
      return double.infinity;
    }

    return Geolocator.distanceBetween(
          maPosition!.latitude,
          maPosition!.longitude,
          (pharmacie['latitude'] as num).toDouble(),
          (pharmacie['longitude'] as num).toDouble(),
        ) /
        1000;
  }

  // Vérifier les horaires simples : 08:00-20:00 ou 24/7
  bool? estOuverte(Map<String, dynamic> pharmacie) {
    final horaires = pharmacie['horaires']?.toString();

    if (horaires == null || horaires == 'Non renseignés') {
      return null;
    }

    if (horaires.trim() == '24/7') return true;

    final regex = RegExp(r'(\d{2}):(\d{2})-(\d{2}):(\d{2})');

    final match = regex.firstMatch(horaires);

    if (match == null) return null;

    final debut = int.parse(match.group(1)!) * 60 + int.parse(match.group(2)!);

    final fin = int.parse(match.group(3)!) * 60 + int.parse(match.group(4)!);

    final maintenant = DateTime.now();
    final heure = maintenant.hour * 60 + maintenant.minute;

    if (fin > debut) {
      return heure >= debut && heure < fin;
    }

    return heure >= debut || heure < fin;
  }

  // Filtrer les pharmacies selon l'onglet
  List<Map<String, dynamic>> filtrer(
    List<Map<String, dynamic>> liste,
    int index,
  ) {
    List<Map<String, dynamic>> resultat = [];

    switch (index) {
      case 0:
        resultat = List.from(liste);
        break;

      case 1:
        resultat = liste.where((p) => distancePharmacie(p) <= 10).toList();

        resultat.sort(
          (a, b) => distancePharmacie(a).compareTo(distancePharmacie(b)),
        );
        break;

      case 2:
        resultat = liste.where((p) => estOuverte(p) == true).toList();
        break;

      case 3:
        resultat = liste.where((p) => p['de_garde'] == true).toList();
        break;
    }

    return resultat;
  }

  // debut du corps de la page
  // titre de la page et mise en page couleur taille ...
  @override
  Widget build(BuildContext context) {
    return Container(
      // mise en place du conteneur et du background de la page
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppStyle.bgdProfil),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        //barre de navigation AppBarr mise en place
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Colors.transparent,
          elevation: 0,
          // Configuration de la barre de statut Android
          // ici c'est pour afficher la barre du systeme android
          systemOverlayStyle: const SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: Brightness.dark,
            statusBarBrightness: Brightness.light,
          ),
          toolbarHeight: 120,
          centerTitle: true,
          title: Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Pharmacies proche',
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    fontSize: 24.sp,
                    color: AppStyle.titrePrincipalElements,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 1.h),
                Text(
                  'Pharmacie à porter',
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(
                    fontSize: 15.sp,
                    color: AppStyle.greyText,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          actions: [
            IconButton(
              onPressed: _actualiser,
              icon: Container(
                height: 28.h,
                width: 34.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15.r),
                  boxShadow: [
                    BoxShadow(
                      color: AppStyle.greyText.withValues(alpha: 0.15),
                      blurRadius: 6,
                      offset: Offset(1, 1),
                    ),
                  ],
                  color: AppStyle.background,
                ),
                child: const Icon(Icons.refresh_rounded),
              ),
              iconSize: 28,
              tooltip: 'Actualiser',
              color: AppStyle.textesImportantIcones,
            ),
          ],
          // mise en place de tab pour afficher les 4 onglets
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(30.h),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              color: Colors.transparent,
              child: PharmacieTabBar(controller: tabController),
            ),
          ),
        ),
        // le corps de l'application avec les fonctions
        // ici ya plusieurs fonction
        // la liste des pharmacies et l'indicateur de chargement
        body: FutureBuilder<List<Map<String, dynamic>>>(
          future: pharmacies,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              // ici on appelle la classe pour afficher le squelette des pages de chargement
              return const PharmacieSkeleton();
            }
            // ici c'est pour afficher les erreurs pendant le chargement
            if (snapshot.hasError) {
              return Center(
                child: Center(
                  child: Text(
                    textAlign: TextAlign.center,
                    'Erreur : ${snapshot.error}',
                    style: TextStyle(color: Colors.red),
                  ),
                ),
              );
            }

            final liste = snapshot.data ?? [];
            // si on ne trouve pas les pharmacies voici le message que cela affiche
            if (liste.isEmpty) {
              return const Center(child: Text('Aucune pharmacie trouvée.'));
            }

            return TabBarView(
              controller: tabController,

              children: List.generate(4, (index) {
                final resultat = filtrer(liste, index);
                // ici on demande a l'utilisateur s il veut activee sa position
                if (index == 1 && maPosition == null) {
                  return Center(
                    child: ElevatedButton.icon(
                      onPressed: recupererPosition,
                      icon: const Icon(Icons.my_location),
                      label: const Text('Activer ma localisation'),
                    ),
                  );
                }
                // resultat entre les categories si on ne trouve rien voici le message qui s'affiche
                if (resultat.isEmpty) {
                  return const Center(
                    child: Text(
                      'Aucune pharmacie de garde trouvée.',
                      textAlign: TextAlign.center,
                    ),
                  );
                }
                // reactualiser la page
                return RefreshIndicator(
                  onRefresh: () async {
                    setState(() {
                      pharmacies = service.getPharmacies();
                    });
                    await pharmacies;
                  },
                  // MISE EN PLACE DE LA CLASSE PHARMACIECARD
                  // ici on appelle la classe pharmacie pour afficher les cartes de pharmacie
                  child: ListView.builder(
                    itemCount: resultat.length,
                    itemBuilder: (context, index) {
                      // classe PharmacieCard
                      return PharmacieCard(
                        // resultat des pharmacies
                        pharmacie: resultat[index],
                        // distances
                        distance: distancePharmacie(resultat[index]),
                      );
                    },
                  ),
                );
              }),
            );
          },
        ),
      ),
    );
  }
}

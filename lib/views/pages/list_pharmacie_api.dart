import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geolocator/geolocator.dart';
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

  static const Color vert = Color.fromRGBO(118, 170, 70, 1.0);

  @override
  void initState() {
    super.initState();

    tabController = TabController(length: 4, vsync: this);

    pharmacies = service.getPharmacies();

    recupererPosition();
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

  // Carte de chaque pharmacie
  Widget pharmacieCard(Map<String, dynamic> pharmacie) {
    final distance = distancePharmacie(pharmacie);
    estOuverte(pharmacie);

    return Card(
      color: Color.fromARGB(137, 229, 242, 222),
      margin: EdgeInsets.symmetric(horizontal: 15.w, vertical: 8.h),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.r)),
      child: Padding(
        padding: EdgeInsets.all(15.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.local_pharmacy, color: vert, size: 26.sp),
                SizedBox(width: 10.w),
                Expanded(
                  child: Text(
                    pharmacie['nom']?.toString() ?? 'Pharmacie sans nom',
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 16.sp,
                    ),
                  ),
                ),
              ],
            ),
            // espacement entre les elements
            const SizedBox(height: 20),
          // liste des infomartions des pharmacies affichées
            info(Icons.location_on, pharmacie['adresse']),

            info(Icons.location_city, pharmacie['ville']),

            info(Icons.access_time, pharmacie['horaires']),

            info(Icons.phone, pharmacie['telephone']),

            info(Icons.nights_stay_sharp, pharmacie['de_garde']),

            // affichage des kilometre
            if (distance != double.infinity)
              info(Icons.near_me, '${distance.toStringAsFixed(1)} km de vous'),
          ],
        ),
      ),
    );
  }
      // affichage des icons data et les elements de la liste
  Widget info(IconData icon, dynamic valeur) {
    if (valeur == null ||
        valeur.toString().isEmpty ||
        valeur == 'Non disponible') {
      return const SizedBox.shrink();
    }
    // mise en place des elements à l'interieure du conteneur
    // couleur texte et tailles des elements à l'interieure du conteneur
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        children: [
          Icon(icon, color: vert, size: 22.sp),
          SizedBox(width: 10.w),
          Expanded(
            child: Text(
              valeur.toString(),
              style: TextStyle(
                color: Colors.black,
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // debut du corps de la page
  // titre de la page et mise en page couleur taille ...
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.only(top: 20.h),
        child: Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            centerTitle: true,
            title: Text(
              'Acces rapide aux Pharmacies',
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                fontSize: 22.sp,
                color: const Color.fromRGBO(118, 170, 70, 1.0),
                fontWeight: FontWeight.w600,
              ),
            ),
            // mise en place de tab pour afficher les 3 onglets
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(80),
              child: Padding(
                padding: const EdgeInsets.only(bottom: 5, top: 10, right: 0),
                child: TabBar(
                  controller: tabController,
                  isScrollable: true,
                  labelColor: Color.fromRGBO(118, 170, 70, 1.0),
                  unselectedLabelColor: Colors.black45,
                  indicatorColor: Color.fromRGBO(118, 170, 70, 1.0),
                  indicatorWeight: 5,
                  // mise en place des icone et nom des onglets
                  // taille des onglets
                  tabs: const [
                    Tab(icon: Icon(Icons.list, size: 22), text: 'Toutes'),
                    Tab(icon: Icon(Icons.near_me, size: 22), text: 'Proches'),
                    Tab(
                      icon: Icon(Icons.access_time, size: 22),
                      text: 'Ouvertes',
                    ),
                    Tab(
                      icon: Icon(Icons.nights_stay_sharp, size: 22),
                      text: 'De garde',
                    ),
                  ],
                ),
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
                return const Center(
                  child: CircularProgressIndicator(
                    color: Color.fromRGBO(118, 170, 70, 1.0),
                  ),
                );
              }
              // ici c'est pour afficher les erreurs pendant le chargement
              if (snapshot.hasError) {
                return Center(child: Text('Erreur : ${snapshot.error}'));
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
                  // ici on demande a l'utilisateur sil veut activee sa position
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
                    child: ListView.builder(
                      itemCount: resultat.length,
                      itemBuilder: (context, index) {
                        return pharmacieCard(resultat[index]);
                      },
                    ),
                  );
                }),
              );
            },
          ),
        ),
      ),
    );
  }
}

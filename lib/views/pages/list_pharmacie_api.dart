import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geolocator/geolocator.dart';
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

  // mise en place des couleurs
  // couleur utiliser comme couleur principale
  static const Color vert = Color.fromRGBO(118, 170, 70, 1.0);
  //couleur à l'interrieure des cartes
  static const Color colorcarte = Color.fromARGB(137, 229, 242, 222);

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

  // Carte de chaque pharmacie
  Widget pharmacieCard(Map<String, dynamic> pharmacie) {
    final distance = distancePharmacie(pharmacie);
    estOuverte(pharmacie);

    return Card(
      color: colorcarte,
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

  // mise de la taille des boutons du tabar
  Widget _buildTab(IconData icon, String titre) {
    return Tab(
      height: 45.h,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [Icon(icon, size: 18.sp), SizedBox(width: 6.w), Text(titre)],
      ),
    );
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
          image: AssetImage(AppStyle.bgdMitis2),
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
          toolbarHeight: 135,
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
            Padding(
              padding: const EdgeInsets.only(bottom: 7),
              child: IconButton(
                onPressed: _actualiser,
                icon: const Icon(Icons.refresh_rounded),
                iconSize: 28,
                tooltip: 'Actualiser',
                color:AppStyle.textesImportantIcones,
              ),
            ),
          ],
          // mise en place de tab pour afficher les 3 onglets
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(30.h),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
              color: Colors.white,
              child: TabBar(
                controller: tabController,
                isScrollable: true,
                tabAlignment:
                    TabAlignment.start, // alinement du tabbar au debut
                dividerColor: Colors.transparent, // supression de la ligne
                indicatorColor:
                    Colors.transparent, // la couleur en bas du texte
                // la couleur du texte dans le bouton
                labelColor: Colors.white,
                unselectedLabelColor: AppStyle.greyText.withValues(alpha: 0.8),
                // le style du texte
                labelStyle: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                ),
                unselectedLabelStyle: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                ),
                labelPadding: EdgeInsets.symmetric(horizontal: 16.w),
                indicatorWeight: 5,
                // la couleur de font du bouton selectionner
                indicatorSize: TabBarIndicatorSize.tab,
                indicator: BoxDecoration(
                  color: AppStyle.textesImportantIcones,
                  borderRadius: BorderRadius.circular(30.r),
                ),
                // la taille du bouton
                indicatorPadding: EdgeInsets.symmetric(
                  vertical: 5.h,
                  horizontal: 1.w,
                ),

                // mise en place des icone et nom des onglets
                // taille des onglets
                tabs: [
                  // appelle de la classe _buildtab pour afficher les elements
                  _buildTab(Icons.list, 'Toutes'),
                  _buildTab(Icons.near_me, 'Proches'),
                  _buildTab(Icons.access_time, 'Ouvertes'),
                  _buildTab(Icons.nights_stay_sharp, 'De garde'),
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
                  color: vert,
                  backgroundColor: colorcarte,
                ),
              );
            }
            // ici c'est pour afficher les erreurs pendant le chargement
            if (snapshot.hasError) {
              return Center(
                child: Center(
                  child: Text(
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
    );
  }
}

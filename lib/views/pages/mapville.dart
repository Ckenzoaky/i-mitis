import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:mitis/views/components/styles/style.dart';
import 'package:mitis/views/database/activitespharma/pharmacie_service.dart';
import 'dart:async';

class CartePharmacies extends StatefulWidget {
  const CartePharmacies({super.key});

  @override
  State<CartePharmacies> createState() => _CartePharmaciesState();
}

class _CartePharmaciesState extends State<CartePharmacies> {
  // fonction pour faire apparaitre les pharmacie sur la map et ouvrir directement la fiche des details de la pharmacie
  void _centrerSurPharmacie(List<Map<String, dynamic>> liste) {
    if (!mounted ||
        !cartePrete ||
        centragePharmacieEffectue ||
        nomPharmacieTransmis == null) {
      return;
    }

    final nomRecherche = nomPharmacieTransmis!.trim().toLowerCase();

    final pharmacie = liste.firstWhere((item) {
      final nom = (item['nom'] ?? '').toString().trim().toLowerCase();

      return nom == nomRecherche;
    }, orElse: () => {});

    if (pharmacie.isEmpty) {
      debugPrint('Pharmacie introuvable : $nomPharmacieTransmis');
      centragePharmacieEffectue = true;
      return;
    }

    final lat = pharmacie['latitude'];
    final lon = pharmacie['longitude'];

    if (lat == null || lon == null) {
      debugPrint('Coordonnées GPS indisponibles');
      centragePharmacieEffectue = true;
      return;
    }

    final position = LatLng((lat as num).toDouble(), (lon as num).toDouble());

    pharmacieSelectionnee = pharmacie;

    // Mettre à jour la recherche
    rechercheController.text = pharmacie['nom'] ?? '';
    recherche = pharmacie['nom'] ?? '';

    centrageInitialEffectue = true;
    centragePharmacieEffectue = true;

    // Centrer la carte sur la pharmacie
    mapController.move(position, 17);

    // Ouvrir automatiquement la fiche après le déplacement
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      _afficherDetails(pharmacie);
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (argumentsLus) return;
    argumentsLus = true;

    final arguments = ModalRoute.of(context)?.settings.arguments;

    if (arguments is LatLng) {
      // Conserver la compatibilité avec l'ancienne navigation GPS
      positionTransmise = arguments;
    } else if (arguments is Map) {
      nomPharmacieTransmis = arguments['nomPharmacie']?.toString();
    }
  }

  // pour afficher le nom de la pharmacie sur la carte depuis la page medicamentassurance
  String? nomPharmacieTransmis;
  bool centragePharmacieEffectue = false;
  final TextEditingController rechercheController = TextEditingController();
  // ma position sur la map
  final MapController mapController = MapController();
  // ma position de la page d'accueil
  LatLng? positionTransmise;
  bool argumentsLus = false;
  // fin de la position
  bool cartePrete = false;
  bool centrageInitialEffectue = false;
  // ajout de la fonction pour pour centre la map sur l'utilisateur
  void _centrerCarteSurPosition() {
    if (!mounted || !cartePrete || centrageInitialEffectue) {
      return;
    }

    // Priorité à la position reçue depuis UserInfo
    final position =
        positionTransmise ??
        (positionUtilisateur != null
            ? LatLng(
              positionUtilisateur!.latitude,
              positionUtilisateur!.longitude,
            )
            : null);

    if (position == null) return;

    mapController.move(position, 16);

    centrageInitialEffectue = true;
  }

  // mise en place de la barre de recherche inteligente
  // la barre de recherche inteligente
  final FocusNode rechercheFocus = FocusNode();

  StreamSubscription<Position>? positionSubscription;

  String recherche = '';
  String filtreActif = 'Toutes';

  Map<String, dynamic>? pharmacieSelectionnee;
  // fin de la fonction de la barre de recherche
  final PharmacieService service = PharmacieService();

  late Future<List<Map<String, dynamic>>> pharmacies;
  // mise en place de des differente onglets
  // verifier si la pharmacie est ouverte
  bool estOuverte(Map<String, dynamic> pharmacie) {
    // fonction pour l'heure
    final horaires = (pharmacie['horaires'] ?? '').toString().trim();

    if (horaires.contains('24/7') ||
        horaires.toLowerCase().contains('24h/24')) {
      return true;
    }

    final match = RegExp(
      r'(\d{1,2}:\d{2})\s*-\s*(\d{1,2}:\d{2})',
    ).firstMatch(horaires);

    if (match == null) return false;

    final maintenant = DateTime.now();
    final debut = match.group(1)!.split(':');
    final fin = match.group(2)!.split(':');

    final minutesActuelles = maintenant.hour * 60 + maintenant.minute;
    final minutesDebut = int.parse(debut[0]) * 60 + int.parse(debut[1]);
    final minutesFin = int.parse(fin[0]) * 60 + int.parse(fin[1]);

    if (minutesFin < minutesDebut) {
      return minutesActuelles >= minutesDebut || minutesActuelles <= minutesFin;
    }

    return minutesActuelles >= minutesDebut && minutesActuelles <= minutesFin;
  }
  // de verification pharmacie ouverte

  // verifier si la pharmacie est de garde
  bool estDeGarde(Map<String, dynamic> pharmacie) {
    // fonction de pharmacie de garde
    final valeur = pharmacie['de_garde'];

    if (valeur == true) return true;

    final texte = valeur.toString().toLowerCase();

    return texte == 'true' || texte == '1' || texte == 'oui';
  }

  // fin de la verification de pharmacie de garde
  // calcule de la distance de la pharmacie
  double distancePharmacie(Map<String, dynamic> pharmacie) {
    if (positionUtilisateur == null ||
        pharmacie['latitude'] == null ||
        pharmacie['longitude'] == null) {
      return double.infinity;
    }

    return Geolocator.distanceBetween(
          positionUtilisateur!.latitude,
          positionUtilisateur!.longitude,
          (pharmacie['latitude'] as num).toDouble(),
          (pharmacie['longitude'] as num).toDouble(),
        ) /
        1000;
  }

  // list pour le filtrage des pharmacies
  List<Map<String, dynamic>> filtrerPharmacies(
    List<Map<String, dynamic>> liste,
  ) {
    final terme = recherche.toLowerCase().trim();

    List<Map<String, dynamic>> resultat =
        liste.where((pharmacie) {
          final nom = (pharmacie['nom'] ?? '').toString().toLowerCase();
          final adresse = (pharmacie['adresse'] ?? '').toString().toLowerCase();

          final correspondRecherche =
              terme.isEmpty || nom.contains(terme) || adresse.contains(terme);

          if (!correspondRecherche) return false;

          switch (filtreActif) {
            case 'Ouvertes':
              return estOuverte(pharmacie);

            case 'Proches':
              return distancePharmacie(pharmacie) <= 10;

            case 'De garde':
              return estDeGarde(pharmacie);

            default:
              return true;
          }
        }).toList();

    if (filtreActif == 'Proches') {
      resultat.sort(
        (a, b) => distancePharmacie(a).compareTo(distancePharmacie(b)),
      );
    }

    return resultat;
  }

  // fin de la partie de filtrage
  // detaile sur les lignes sur la description des pharmacies
  Widget _ligneDetail(
    IconData icone,
    String titre,
    String valeur, {
    Color? couleurValeur,
  }) {
    // mise en place du conteneur et decoration
    // le conteneur ou est afficher les details de la pharmacie selectionner
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // couleur des icones à l'interieur du conteneur
        Container(
          // conteneur des icones
          height: 30.h,
          width: 34.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(50.r),
            color: AppStyle.fondDouxZoneSecondaire.withValues(alpha: 0.6),
          ),
          // mise en place de l'icone
          child: Icon(
            icone,
            color: AppStyle.textesImportantIcones,
            size: 24.sp,
          ),
        ),
        // espacement entre icon et texte
        SizedBox(width: 20.w),
        // mise en place du texte
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                titre,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: AppStyle.greyText,
                  fontWeight: FontWeight.w500,
                ),
              ),
              // espacement
              SizedBox(height: 1.h),
              // espacement
              Text(
                valeur,
                // style de texte
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                  color: couleurValeur ?? AppStyle.blackText,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // fin de l'interieur de la fenetre des informations de la pharmacie
  // creation des filtre visuel
  Widget _construireFiltres() {
    final filtres = [
      {'nom': 'Toutes', 'icone': Icons.grid_view_rounded},
      {'nom': 'Ouvertes', 'icone': Icons.circle},
      {'nom': 'Proches', 'icone': Icons.location_on},
      {'nom': 'De garde', 'icone': Icons.nightlight_round},
    ];
    // mise en place du conteneur de la barre de filtre
    // toutes ouvertes proches de gardes
    return SizedBox(
      height: 34.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        itemCount: filtres.length,
        separatorBuilder: (_, __) => SizedBox(width: 9.w),
        itemBuilder: (context, index) {
          final nom = filtres[index]['nom'] as String;
          final icone = filtres[index]['icone'] as IconData;
          final selectionne = filtreActif == nom;
          // bouton clicable
          return GestureDetector(
            onTap: () {
              setState(() {
                filtreActif = nom;
              });
            },
            // animation lorsque que l'on click
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              // couleur
              // couleur du conteneur de onglets de filtrage
              decoration: BoxDecoration(
                color:
                    selectionne
                        ? AppStyle.textesImportantIcones
                        : AppStyle.white,
                borderRadius: BorderRadius.circular(30.r),
              ),
              // mise en place de l'icone
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    icone,
                    size: 18.sp,
                    color:
                        selectionne
                            ? AppStyle.white
                            : AppStyle.greyText.withValues(alpha: 0.8),
                  ),
                  // espacement
                  SizedBox(width: 7.w),
                  // espacement
                  // mise en place du texte des elements
                  Text(
                    nom,
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                      color: selectionne ? AppStyle.white : AppStyle.greyText,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // fin du conteneur de filtrage avec les boutons t o p d
  // suggestion de pharmacie par recherche
  // affiches des pharmacie suggerer et leur conteneur
  Widget _construireRecherche(List<Map<String, dynamic>> liste) {
    // les des suggestions pour les pharmacies
    // le nom ou l'adresse de la pharmacie
    final suggestions =
        liste
            .where((pharmacie) {
              final nom = (pharmacie['nom'] ?? '').toString().toLowerCase();
              final adresse =
                  (pharmacie['adresse'] ?? '').toString().toLowerCase();

              final terme = recherche.toLowerCase().trim();

              return terme.isNotEmpty &&
                  (nom.contains(terme) || adresse.contains(terme));
            })
            .take(5)
            .toList();
    // conteneur de la l'affichage de la barre de sugestion
    // mise en place du conteneur
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // conteneur pour la barre de recherche
        Container(
          // taille de la barre de recherche
          // mise en place de la decoration du conteneur
          height: 40.h,
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          decoration: BoxDecoration(
            color: AppStyle.white,
            borderRadius: BorderRadius.circular(40.r),
            boxShadow: [
              BoxShadow(
                color: AppStyle.greyText.withValues(alpha: 0.5),
                blurRadius: 2,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          // mise en place de l'interieur de la barre
          // texte et icone
          child: Row(
            children: [
              Icon(
                // mise en place de l'icon dans la barre de recherche
                Icons.search,
                color: AppStyle.textesImportantIcones,
                size: 28.sp,
                fontWeight: FontWeight.w500,
              ),
              // espacement
              SizedBox(width: 12.w),
              // espacement
              // mise en place du textfield
              Expanded(
                child: TextField(
                  // taille du curseur et la couleur
                  cursorColor: AppStyle.textesImportantIcones,
                  cursorHeight: 18.h,
                  // controleur
                  controller: rechercheController,
                  focusNode: rechercheFocus,
                  onChanged: (valeur) {
                    setState(() {
                      recherche = valeur;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: 'Rechercher une pharmacie...',
                    hintStyle: TextStyle(
                      fontSize: 14.sp,
                      color: AppStyle.greyText,
                    ),

                    border: InputBorder.none,
                    isDense: true,
                  ),
                ),
              ),
              // fonction, pour afficher la x
              if (recherche.isNotEmpty)
                GestureDetector(
                  onTap: () {
                    rechercheController.clear();
                    setState(() {
                      recherche = '';
                    });
                  },
                  child: Icon(Icons.close, color: AppStyle.greyText),
                ),
            ],
          ),
        ),
        // du conteneur du textfield
        // Suggestions
        // conteneur de la fil d'attente des suggestion
        if (recherche.isNotEmpty)
          Container(
            // mise en place du conteneur
            margin: EdgeInsets.only(top: 10.h),
            constraints: BoxConstraints(maxHeight: 240.h),
            decoration: BoxDecoration(
              color: AppStyle.white,
              borderRadius: BorderRadius.circular(18.r),
              boxShadow: [
                BoxShadow(
                  color: AppStyle.blackText.withValues(alpha: 0.10),
                  blurRadius: 5,
                ),
              ],
            ),
            // fin de la du conteneur de suggestion
            child:
                suggestions.isEmpty
                    ? Padding(
                      padding: EdgeInsets.all(16.w),
                      child: const Text('Aucune pharmacie trouvée'),
                    )
                    : ListView.separated(
                      shrinkWrap: true,
                      padding: EdgeInsets.zero,
                      itemCount: suggestions.length,
                      separatorBuilder: (_, __) => const Divider(height: 1),
                      itemBuilder: (context, index) {
                        final pharmacie = suggestions[index];
                        // mise en place des informations dans les suggestions de pharmacie
                        // icon
                        return ListTile(
                          // icone
                          leading: Icon(
                            Icons.local_hospital_rounded,
                            color: AppStyle.textesImportantIcones,
                            size: 29.sp,
                          ),
                          // texte
                          // mise en place du texte couleur et decoration
                          title: Text(
                            style: Theme.of(
                              context,
                            ).textTheme.bodyMedium!.copyWith(
                              fontSize: 16.sp,
                              color: AppStyle.blackText,
                              fontWeight: FontWeight.w600,
                            ),
                            pharmacie['nom'] ?? 'Pharmacie',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          // mise en place du deuxiement texte
                          // decoration du texte
                          subtitle: Text(
                            style: Theme.of(
                              context,
                            ).textTheme.bodyMedium!.copyWith(
                              fontSize: 14.sp,
                              color: AppStyle.greyText,
                              fontWeight: FontWeight.w400,
                            ),
                            pharmacie['adresse'] ?? 'Adresse indisponible',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          // one tap
                          // pour voir la position des pharmacies
                          onTap: () {
                            final lat = pharmacie['latitude'];
                            final lon = pharmacie['longitude'];

                            if (lat != null && lon != null) {
                              mapController.move(
                                LatLng(
                                  (lat as num).toDouble(),
                                  (lon as num).toDouble(),
                                ),
                                16,
                              );
                            }
                            // selectionner la recherche de la pharmaie
                            setState(() {
                              rechercheController.text = pharmacie['nom'] ?? '';
                              recherche = pharmacie['nom'] ?? '';
                              pharmacieSelectionnee = pharmacie;
                            });

                            rechercheFocus.unfocus();
                            _afficherDetails(pharmacie);
                          },
                        );
                      },
                    ),
          ),
      ],
    );
  }

  // fin des methode pour la recherche des pharmacies
  //////////////////////////
  // methode pour la position de l'utilisateur
  Position? positionUtilisateur;

  @override
  void initState() {
    super.initState();
    pharmacies = service.getPharmacies();
    _suivrePosition();
  }

  // Récupérer la position GPS
  // mise en place de l'utilisateur et sa position
  Future<void> _suivrePosition() async {
    try {
      bool actif = await Geolocator.isLocationServiceEnabled();

      if (!mounted || !actif) return;

      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (!mounted) return;

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        return;
      }

      Position position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );

      if (!mounted) return;

      setState(() {
        positionUtilisateur = position;
      });

      // Centrer la carte sur la position GPS
      _centrerCarteSurPosition();

      await positionSubscription?.cancel();

      if (!mounted) return;

      positionSubscription = Geolocator.getPositionStream(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          distanceFilter: 10,
        ),
      ).listen((position) {
        if (!mounted) return;

        setState(() {
          positionUtilisateur = position;
        });
      });
    } catch (e) {
      debugPrint('Erreur GPS : $e');
    }
  }

  // le bouton de recentrage de l'utilisateur
  Future<void> _centrerSurUtilisateur() async {
    try {
      if (positionUtilisateur == null) {
        await _suivrePosition();
      }

      if (!mounted || positionUtilisateur == null) return;

      mapController.move(
        LatLng(positionUtilisateur!.latitude, positionUtilisateur!.longitude),
        16,
      );
    } catch (e) {
      debugPrint('Erreur recentrage : $e');
    }
  }

  @override
  void dispose() {
    positionSubscription?.cancel();

    rechercheController.dispose();
    rechercheFocus.dispose();

    super.dispose();
  }

  /////////////////////////////////////////
  // Afficher les informations d'une pharmacie
  void _afficherDetails(Map<String, dynamic> pharmacie) {
    final distance = distancePharmacie(pharmacie);
    // la fenetre qui affiche les details de la pharmacie
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppStyle.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30.r)),
      ),
      // mise en place du conteneur
      builder: (context) {
        return Padding(
          padding: EdgeInsets.fromLTRB(22.w, 10.h, 22.w, 18.h),
          child: SafeArea(
            top: false,
            child: Column(
              // la petite trace en haut du conteneur
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  // les traits du conteneur des details des pharmacies
                  child: Container(
                    width: 45.w,
                    height: 5.h,
                    decoration: BoxDecoration(
                      color: AppStyle.textesImportantIcones,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                  ),
                ),
                // espacement
                SizedBox(height: 22.h),
                // espacement
                Row(
                  children: [
                    Container(
                      width: 48.w,
                      height: 44.h,
                      decoration: BoxDecoration(
                        color: AppStyle.fondDouxZoneSecondaire.withValues(
                          alpha: 0.5,
                        ),
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: Icon(
                        Icons.local_hospital_rounded,
                        color: AppStyle.textesImportantIcones,
                        size: 32.sp,
                      ),
                    ),
                    // espacement horizontal
                    SizedBox(width: 13.w),
                    // espacement horizontal
                    // mise en place du texte pharmacie
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            pharmacie['nom'] ?? 'Pharmacie',
                            style: TextStyle(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w800,
                              color: AppStyle.blackText,
                            ),
                          ),
                          // espacement
                          SizedBox(height: 2.h),
                          // espacement
                          // le texte de la distance
                          Text(
                            distance.isFinite
                                ? '${distance.toStringAsFixed(1)} km de vous'
                                : 'Distance indisponible',
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: AppStyle.greyText,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                // espacement entre le nom de la pharmacie et les details de la pharmacie
                SizedBox(height: 22.h),
                // debut des details des informations
                _ligneDetail(
                  Icons.location_on_rounded,
                  'Adresse',
                  pharmacie['adresse'] ?? 'Non renseignée',
                ),
                SizedBox(height: 10.h),
                _ligneDetail(
                  Icons.access_time,
                  'Heures d’ouverture',
                  pharmacie['horaires'] ?? 'Non renseignées',
                ),
                SizedBox(height: 10.h),
                _ligneDetail(
                  Icons.nightlight_round,
                  'Pharmacie de garde',
                  estDeGarde(pharmacie) ? 'Oui' : 'Non',
                  couleurValeur:
                      estDeGarde(pharmacie)
                          ? AppStyle.textesImportantIcones
                          : Colors.red,
                ),
                SizedBox(height: 10.h),
                _ligneDetail(
                  Icons.circle,
                  'Statut actuel',
                  estOuverte(pharmacie) ? 'Ouverte' : 'Fermée',
                  couleurValeur:
                      estOuverte(pharmacie)
                          ? AppStyle.textesImportantIcones
                          : Colors.red,
                ),
                SizedBox(height: 10.h),
              ],
            ),
          ),
        );
      },
    );
  }

  // corps de la page
  // mise en place du titre et de l'icone pour rafraichir la map
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // le background de la carte
      backgroundColor: Colors.white,
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: pharmacies,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(
                color: AppStyle.textesImportantIcones,
              ),
            );
          }

          if (snapshot.hasError) {
            return Center(child: Text('Erreur : ${snapshot.error}'));
          }

          final liste = snapshot.data ?? [];
          final resultat = filtrerPharmacies(liste);
          // affichement de la carte
          return Stack(
            children: [
              // CARTE
              Positioned.fill(
                child: FlutterMap(
                  mapController: mapController,
                  options: MapOptions(
                    // zoom de la map
                    initialCenter: const LatLng(0.39, 9.45),
                    initialZoom: 12,
                    minZoom: 10,
                    maxZoom: 20,
                    //ma position
                    onMapReady: () {
                      cartePrete = true;

                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        if (!mounted) return;

                        if (nomPharmacieTransmis != null) {
                          _centrerSurPharmacie(liste);
                        } else {
                          _centrerCarteSurPosition();
                        }

                        setState(() {});
                      });
                    },
                  ),
                  // mise en place de l'api des pharmacie
                  children: [
                    TileLayer(
                      urlTemplate:
                          'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                      userAgentPackageName: 'com.example.pharmacie',
                    ),

                    MarkerLayer(
                      markers: [
                        ...resultat.map((pharmacie) {
                          final lat = pharmacie['latitude'];
                          final lon = pharmacie['longitude'];

                          if (lat == null || lon == null) {
                            return null;
                          }

                          return Marker(
                            point: LatLng(
                              (lat as num).toDouble(),
                              (lon as num).toDouble(),
                            ),
                            width: 50,
                            height: 55,
                            child: GestureDetector(
                              onTap: () {
                                _afficherDetails(pharmacie);
                              },
                              child: Icon(
                                Icons.health_and_safety_outlined,
                                color: AppStyle.textesImportantIcones,
                                size: 35.sp,
                              ),
                            ),
                          );
                        }).whereType<Marker>(),

                        // POSITION GPS
                        if (positionUtilisateur != null)
                          Marker(
                            point: LatLng(
                              positionUtilisateur!.latitude,
                              positionUtilisateur!.longitude,
                            ),
                            width: 40.w,
                            height: 40.h,
                            child: Container(
                              decoration: BoxDecoration(
                                color: AppStyle.degradeIconesAccents.withValues(
                                  alpha: 0.4,
                                ),
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Container(
                                  width: 22,
                                  height: 22,
                                  decoration: BoxDecoration(
                                    color: AppStyle.textesImportantIcones,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 2,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),

                    RichAttributionWidget(
                      attributions: [
                        TextSourceAttribution('OpenStreetMap contributors'),
                      ],
                    ),
                  ],
                ),
              ),

              // ZONE SUPERIEURE : RECHERCHE + FILTRES
              Positioned(
                top: 12.h,
                left: 0,
                right: 0,
                child: SafeArea(
                  bottom: false,
                  child: Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: _construireRecherche(liste),
                      ),

                      SizedBox(height: 13.h),

                      _construireFiltres(),
                    ],
                  ),
                ),
              ),
              // mise en place du bouton de GPS a droit en bas
              // BOUTON GPS EN BAS A DROITE
              Positioned(
                right: 20.w,
                bottom: 100.h,
                child: Material(
                  color: AppStyle.white,
                  elevation: 5,
                  shape: const CircleBorder(),
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: _centrerSurUtilisateur,
                    child: SizedBox(
                      width: 50.w,
                      height: 50.h,
                      child: Icon(
                        Icons.my_location,
                        color: AppStyle.titrePrincipalElements,
                        size: 28.sp,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

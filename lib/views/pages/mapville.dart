import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:mitis/views/database/activitespharma/pharmacie_service.dart';

class CartePharmacies extends StatefulWidget {
  const CartePharmacies({super.key});

  @override
  State<CartePharmacies> createState() => _CartePharmaciesState();
}

class _CartePharmaciesState extends State<CartePharmacies> {
  final PharmacieService service = PharmacieService();

  final MapController mapController = MapController();

  late Future<List<Map<String, dynamic>>> pharmacies;

  Position? positionUtilisateur;

  @override
  void initState() {
    super.initState();
    pharmacies = service.getPharmacies();
    _suivrePosition();
  }

  // Récupérer la position GPS
  Future<void> _suivrePosition() async {
    try {
      bool actif = await Geolocator.isLocationServiceEnabled();

      if (!actif) return;

      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        return;
      }

      Geolocator.getPositionStream(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          distanceFilter: 10,
        ),
      ).listen((position) {
        if (mounted) {
          setState(() {
            positionUtilisateur = position;
          });
        }
      });
    } catch (e) {
      debugPrint('Erreur GPS : $e');
    }
  }

  // Actualiser les pharmacies
  void _actualiser() {
    setState(() {
      pharmacies = service.getPharmacies();
    });
  }

  // Afficher les informations d'une pharmacie
  void _afficherDetails(Map<String, dynamic> pharmacie) {
    showModalBottomSheet(
      context: context,
      // background de la fenetre qui s'affiche sur la map
      backgroundColor: const Color(0xFF1C2421),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                pharmacie['nom'] ?? 'Pharmacie',
                style: TextStyle(
                  color: Color.fromRGBO(118, 170, 70, 1.0),
                  fontSize: 22.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              _info(Icons.location_on, pharmacie['adresse']),

              _info(Icons.phone, pharmacie['telephone']),

              _info(Icons.access_time, pharmacie['horaires']),

              const SizedBox(height: 15),
            ],
          ),
        );
      },
    );
  }

  Widget _info(IconData icon, dynamic valeur) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          Icon(icon, color: const Color.fromRGBO(118, 170, 70, 1.0)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              valeur?.toString() ?? 'Non disponible',
              style: const TextStyle(color: Colors.white70),
            ),
          ),
        ],
      ),
    );
  }

  // mise en place du titre et de l'icone pour rafraichir la map
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // couleur background corps
      backgroundColor: Color(0xffffffff),
      appBar: AppBar(
        // couleur background appbar
        backgroundColor: const Color(0xffffffff),
        // couleur de l'icone de rafraichisssement
        foregroundColor: Color.fromRGBO(118, 170, 70, 1.0),
        title: Padding(
          padding: EdgeInsets.only(top: 25.h),
          child: Center(
            child: Text(
              'Acces cartes Pharmacies',
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                fontSize: 22.sp,
                color: const Color.fromRGBO(118, 170, 70, 1.0),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(top: 18.h),
            child: IconButton(
              onPressed: _actualiser,
              icon: const Icon(Icons.refresh),
              iconSize: 30,
              tooltip: 'Actualiser',
            ),
          ),
        ],
      ),

      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: pharmacies,

        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(
                backgroundColor: Color.fromRGBO(118, 170, 70, 1.0),
              ),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                'Erreur : ${snapshot.error}',
                style: const TextStyle(color: Colors.red),
                textAlign: TextAlign.center,
              ),
            );
          }

          final liste = snapshot.data ?? [];

          return FlutterMap(
            mapController: mapController,

            options: MapOptions(
              initialCenter: const LatLng(0.39, 9.45),
              initialZoom: 12,
              minZoom: 12,
              maxZoom: 20,
            ),

            children: [
              // Carte OpenStreetMap
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.pharmacie',
              ),

              // Marqueurs des pharmacies
              MarkerLayer(
                markers: [
                  ...liste.map((pharmacie) {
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
                      height: 50,

                      child: GestureDetector(
                        onTap: () {
                          _afficherDetails(pharmacie);
                        },
                        child: const Icon(
                          Icons.local_pharmacy_outlined,
                          color: Color.fromRGBO(118, 170, 70, 1.0),
                          size: 38,
                        ),
                      ),
                    );
                  }).whereType<Marker>(),

                  // Position de l'utilisateur
                  if (positionUtilisateur != null)
                    Marker(
                      point: LatLng(
                        positionUtilisateur!.latitude,
                        positionUtilisateur!.longitude,
                      ),
                      width: 45,
                      height: 45,
                      child: const Icon(
                        Icons.my_location,
                        color: Colors.blue,
                        size: 35,
                      ),
                    ),
                ],
              ),

              // Attribution OpenStreetMap
              RichAttributionWidget(
                attributions: [
                  TextSourceAttribution('OpenStreetMap contributors'),
                ],
              ),
            ],
          );
        },
      ),

      // Bouton de localisation
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        onPressed: () async {
          await _suivrePosition();

          if (positionUtilisateur != null) {
            mapController.move(
              LatLng(
                positionUtilisateur!.latitude,
                positionUtilisateur!.longitude,
              ),
              15,
            );
          }
        },
        child: const Icon(Icons.my_location, color: Colors.white),
      ),
    );
  }
}

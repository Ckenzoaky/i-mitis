import 'dart:async';
import 'package:mitis/views/pages/mapville.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:latlong2/latlong.dart';
import 'package:mitis/views/components/styles/style.dart';

class UserInfo extends StatefulWidget {
  const UserInfo({super.key});

  @override
  State<UserInfo> createState() => _UserInfoState();
}

class _UserInfoState extends State<UserInfo> {
  final Geocoding geocoding = Geocoding();
  int derniereRecherche = 0;

  Position? positionUtilisateur;
  StreamSubscription<Position>? positionSubscription;

  String localisation = 'Recherche de votre position...';

  @override
  void initState() {
    super.initState();
    _demarrerSuiviPosition();
  }

  // Récupération de la position GPS
  Future<void> _demarrerSuiviPosition() async {
    try {
      bool serviceActif = await Geolocator.isLocationServiceEnabled();

      if (!serviceActif) {
        if (mounted) {
          setState(() {
            localisation = 'GPS désactivé';
          });
        }
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        if (mounted) {
          setState(() {
            localisation = 'Localisation non autorisée';
          });
        }
        return;
      }

      // Position initiale
      Position position = await Geolocator.getCurrentPosition();

      if (!mounted) return;

      await _actualiserLocalisation(position);

      // Suivi en temps réel
      await positionSubscription?.cancel();

      positionSubscription = Geolocator.getPositionStream(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          distanceFilter: 10,
        ),
      ).listen((nouvellePosition) {
        _actualiserLocalisation(nouvellePosition);
      });
    } catch (e) {
      debugPrint('Erreur localisation : $e');

      if (mounted) {
        setState(() {
          localisation = 'Position indisponible';
        });
      }
    }
  }

  // Conversion des coordonnées en nom de quartier/ville
  Future<void> _actualiserLocalisation(Position position) async {
    if (!mounted) return;
    final numeroRecherche = ++derniereRecherche;

    setState(() {
      positionUtilisateur = position;
    });

    try {
      List<Placemark> lieux = await geocoding.placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );
      if (!mounted || lieux.isEmpty || numeroRecherche != derniereRecherche) {
        return;
      }

      final lieu = lieux.first;

      final quartier = lieu.subLocality;
      final ville =
          lieu.locality ??
          lieu.subAdministrativeArea ??
          lieu.administrativeArea;

      final nouvelleLocalisation = [quartier, ville]
          .where((element) => element != null && element.trim().isNotEmpty)
          .join(', ');

      if (!mounted) return;

      setState(() {
        localisation =
            nouvelleLocalisation.isNotEmpty
                ? nouvelleLocalisation
                : 'Position détectée';
      });
    } catch (e) {
      debugPrint('Erreur géocodage : $e');
    }
  }

  // Ouvrir la carte sur la position actuelle
  void _ouvrirCarte() {
    if (positionUtilisateur == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Votre position est indisponible.')),
      );
      return;
    }

    Navigator.pushNamed(
      context,
      '/CartePharmacies',
      arguments: LatLng(
        positionUtilisateur!.latitude,
        positionUtilisateur!.longitude,
      ),
    );
  }

  @override
  void dispose() {
    positionSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.r),
        color: AppStyle.white,
        border: Border.all(
          width: 1,
          color: AppStyle.lightGrey.withValues(alpha: 0.2),
        ),
        boxShadow: [
          BoxShadow(
            color: AppStyle.greyText.withValues(alpha: 0.1),
            blurRadius: 3,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: ListTile(
        horizontalTitleGap: 4.w,
        minLeadingWidth: 0,
        contentPadding: EdgeInsets.zero,

        leading: ShaderMask(
          shaderCallback:
              (bounds) => const LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  AppStyle.degradeIconesAccents,
                  AppStyle.textesImportantIcones,
                  AppStyle.titrePrincipalElements,
                ],
              ).createShader(bounds),
          child: Icon(
            Icons.location_on_sharp,
            color: Colors.white,
            size: 30.sp,
          ),
        ),

        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'VOUS ÊTES ACTUELLEMENT À,',
              style: Theme.of(context).textTheme.titleSmall!.copyWith(
                fontWeight: FontWeight.w500,
                color: AppStyle.greyText.withValues(alpha: 0.6),
                fontSize: 12.sp,
              ),
            ),
            Text(
              localisation,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.titleMedium!.copyWith(
                fontWeight: FontWeight.w700,
                color: AppStyle.blackText,
                fontSize: 16.sp,
              ),
            ),
          ],
        ),

        trailing: GestureDetector(
          onTap: _ouvrirCarte,
          child: ShaderMask(
            shaderCallback:
                (bounds) => const LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    AppStyle.degradeIconesAccents,
                    AppStyle.textesImportantIcones,
                    AppStyle.textesImportantIcones,
                  ],
                ).createShader(bounds),
            child: Icon(Icons.radar_outlined, color: Colors.white, size: 30.sp),
          ),
        ),
      ),
    );
  }
}

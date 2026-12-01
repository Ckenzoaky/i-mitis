import 'package:flutter/material.dart';

class MapVille extends StatefulWidget {
  const MapVille({super.key});

  @override
  State<MapVille> createState() => _MapVilleState();
}

//comment inserer une map interactive dans flutter avec la localisation de l'utilisateur et les pharmacies les plus proches de l'utilisateur
class _MapVilleState extends State<MapVille> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text('Hello, World!')));
  }
}

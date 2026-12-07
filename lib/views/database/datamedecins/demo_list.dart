import 'package:flutter/material.dart';
import 'package:mitis/views/database/datamedecins/list_medecin.dart';
import 'package:mitis/views/database/datamedecins/my_consultation_profil.dart';

class DemoListMedecin extends StatelessWidget {
  final List<Medecin> medecins = [
    Medecin(
      name: 'Dr XXXXXXXXXX',
      description: 'Generaliste',
      consultation: "Avec CNAMGS : 2000 FCFA n/ Sans CNAMGS : 10 000 FCFA",
      detailshomeswork:
          "Travaille au CHU d'angondje, La clinique Saint-Auguste",
      image: "assets/images/Logo_doctor.png",
      statut: 'Actuellement en conger',
      contact: '074 25 65 36', localisation: 'generaliste', categorie: '',
    ),
    Medecin(
      name: 'Dr XXXXXXXXXX',
      description: 'Pediatre',
      consultation: "Avec CNAMGS : 2000 FCFA n/ Sans CNAMGS : 10 000 FCFA",
      detailshomeswork:
          "Travaille au CHU d'angondje, La clinique Saint-Auguste",
      image: "assets/images/Logo_doctor.png",
      statut: 'Actuellement en fonction',
      contact: '076 15 00 31', localisation: 'pediatre', categorie: '',
    ),
  ];
  DemoListMedecin({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Liste des des medecins')),
      body: ListView.builder(
        itemCount: medecins.length,
        itemBuilder: (context, index) {
          final medecin = medecins[index];
          return ListTile(
            leading: Image.asset(medecin.image),
            title: Text(medecin.name),
            subtitle: Text(medecin.detailshomeswork),
            trailing: Text(medecin.statut),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MyConsultationProfil(medecin: medecin),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

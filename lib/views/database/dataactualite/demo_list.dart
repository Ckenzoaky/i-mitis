import 'package:flutter/material.dart';
import 'package:mitis/views/database/dataactualite/actualite_sante.dart';
import 'package:mitis/views/database/dataactualite/infos_sante.dart';

class DemoListSante extends StatelessWidget {
  final List<InfosSante> infossantes = [
    InfosSante(
      name: 'Dr XXXXXXXXXX',
      details: 'details',
      description: 'Generaliste',
      source: "Avec CNAMGS : 2000 FCFA n/ Sans CNAMGS : 10 000 FCFA",
      image: "assets/images/Logo_doctor.png",
      price: "2000 FCFA",
    ),
    InfosSante(
      name: 'Dr XXXXXXXXXX',
      details: 'details',
      description: 'Generaliste',
      source: "Avec CNAMGS : 2000 FCFA n/ Sans CNAMGS : 10 000 FCFA",
      image: "assets/images/Logo_doctor.png",
      price: "2000 FCFA",
    ),
  ];
  DemoListSante({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Actualite')),
      body: ListView.builder(
        itemCount: infossantes.length,
        itemBuilder: (context, index) {
          final infossante = infossantes[index];
          return ListTile(
            leading: Image.asset(infossante.image),
            title: Text(infossante.name),
            subtitle: Text(infossante.source),
            trailing: Text(infossante.description),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ActualiteSante(infosSante: infossante),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

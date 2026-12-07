import 'package:flutter/material.dart';
import 'package:mitis/views/database/datamedocs/infos_medocs.dart';
import 'package:mitis/views/database/datamedocs/medocs_details.dart';

class DemoListMedoc extends StatelessWidget {
  final List<InfosMedocs> infosmedocs = [
    InfosMedocs(
      name: 'Pharmacie BOUNDAMA',
      localisation:
          "Situer au niveau du marche de Moanda en face de la station",
      image: "assets/images/doliprane.png",
      names: "Doliprane",
      description:
          "Pris en charge par : la CNAMGS et AXA \nForma : Comprimer et Effervesant",
      price: "1500 FCFA sans CNAMGS \n700 FCFA avec CNAMGS",
      statut: "En repture de stock", source: '', details: ''
    ),
    InfosMedocs(
      name: 'Pharmacie BOUNDAMA',
      localisation:
          "Situer au niveau du marche de Moanda en face de la station",
      image: "assets/images/doliprane.png",
      names: "Doliprane",
      description:
          "Pris en charge par : la CNAMGS et AXA \nForma : Comprimer et Effervesant",
      price: "1500 FCFA sans CNAMGS \n700 FCFA avec CNAMGS",
      statut: "En repture de stock", source: '', details: ''
    ),
  ];
  DemoListMedoc({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Actualite')),
      body: ListView.builder(
        itemCount: infosmedocs.length,
        itemBuilder: (context, index) {
          final infosmedoc = infosmedocs[index];
          return ListTile(
            leading: Image.asset(infosmedoc.image),
            title: Text(infosmedoc.name),
            trailing: Text(infosmedoc.description),
            subtitle: Text(infosmedoc.price),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MedocsDetails(infosmedoc: infosmedoc),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

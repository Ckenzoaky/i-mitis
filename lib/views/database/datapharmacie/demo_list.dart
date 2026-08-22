import 'package:flutter/material.dart';
import 'package:mitis/views/database/datapharmacie/pharma_loca.dart';
import 'package:mitis/views/database/datapharmacie/localisation_details.dart';

class DemoListLocalisation extends StatelessWidget {
  final List<LocalisationPharmacy> localisationpharmacys = [
    LocalisationPharmacy(
      name: 'Pharmacie BOUNDAMA',
      localisation:
          "Situer au niveau du marche de Moanda en face de la station",
      image: "assets/images/doliprane.png",
      description:
          "Pris en charge par : la CNAMGS et AXA \nForma : Comprimer et Effervesant",
    ),
    LocalisationPharmacy(
      name: 'Pharmacie BOUNDAMA',
      localisation:
          "Situer au niveau du marche de Moanda en face de la station",
      image: "assets/images/doliprane.png",
      description:
          "Pris en charge par : la CNAMGS et AXA \nForma : Comprimer et Effervesant",
    ),
  ];
  DemoListLocalisation({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pharmacie Proche')),
      body: ListView.builder(
        itemCount: localisationpharmacys.length,
        itemBuilder: (context, index) {
          final localisationpharmacy = localisationpharmacys[index];
          return ListTile(
            leading: Image.asset(localisationpharmacy.image),
            title: Text(localisationpharmacy.name),
            trailing: Text(localisationpharmacy.description),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder:
                      (context) => LocalisationPharmacie(
                        localisationpharmacy: localisationpharmacy,
                      ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

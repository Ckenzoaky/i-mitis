import 'package:flutter/material.dart';

class MonActivite extends StatefulWidget {
  const MonActivite({super.key});

  @override
  State<MonActivite> createState() => _MonActiviteState();
}

class _MonActiviteState extends State<MonActivite> {
  //mise en place de la selection du bouton

  int _selectedIndex = 0;
  //list des boutons qui seront affichés
  final List<String> categories = [
    "Ouvertes",
    "De garde",
    "Proches",
    "Disponibles",
  ];

  // mise en place d'une petite base de données pour les activités
  final List<Map<String, dynamic>> activities = [
    {
      "distance": "2.5 km",
      "date": "12/03/2023",
      "heure": "14:30",
      "duration": "30 min",
      "status": "validée",
      "pace": "5:30 min/km",
    },
    {
      "distance": "3.2 km",
      "date": "13/03/2023",
      "heure": "10:15",
      "duration": "45 min",
      "status": "en cours",
      "pace": "6:00 min/km",
    },
    {
      "distance": "1.8 km",
      "date": "14/03/2023",
      "heure": "09:00",
      "duration": "20 min",
      "status": "annulée",
      "pace": "5:00 min/km",
    },
    {
      "distance": "4.5 km",
      "date": "15/03/2023",
      "heure": "16:45",
      "duration": "60 min",
      "status": "validée",
      "pace": "6:30 min/km",
    },
  ];
  // mise en place du filtrage des activités en fonction du bouton sélectionné
  List<Map<String, dynamic>> get filteredActivities {
    if (_selectedIndex == 3) {
      return activities;
    }
    return activities.where((activity) {
      return activity["status"] == categories[_selectedIndex];
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Mon Activité"),
        elevation: 0,

        backgroundColor: Colors.green,
      ),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),
            //mise en place des boutons
            SizedBox(
              height: 48,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: categories.length,
                separatorBuilder: (context, index) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  bool isSelected = _selectedIndex == index;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedIndex = index;
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.green : Colors.grey[200],
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSelected ? Colors.green : Colors.grey[200]!,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          categories[index],
                          style: TextStyle(
                            fontSize: 16,
                            color: isSelected ? Colors.white : Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

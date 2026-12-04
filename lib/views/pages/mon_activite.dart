import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitis/views/database/activitespharma/activitepharma.dart';

// mise place de la page pour affichés les activités et les recherches en fonction des boutons pour les pharmacies
class MonActivite extends StatefulWidget {
  const MonActivite({super.key});

  @override
  State<MonActivite> createState() => _MonActiviteState();
}

class _MonActiviteState extends State<MonActivite> {
  //mise en place de la selection du bouton

  int _selectedIndex = 0;
  //list des boutons qui seront affichés
  final List<Map<String, dynamic>> categories = [
    {"Nom": "Ouvertes", "icone": Icons.check_circle_outline},
    {"Nom": "De garde", "icone": Icons.nightlight_round},
    {"Nom": "Proches", "icone": Icons.location_on},
    {"Nom": "Disponibles", "icone": Icons.calendar_month_outlined},
  ];

  // mise en place d'une petite base de données pour les activités
  final List<Map<String, dynamic>> activities = [
    {
      "Nom": "Pharmacie Carrefour GIGI",
      "Adresse": "Angondje",
      "Heure": "7h30 - 20h30",
      "Cycle": "De jour uniquement",
      "status": "en cours",
      "pace": "5:30 min/km",
    },
    {
      "Nom": "Pharmacie de Okala",
      "Adresse": "Angondje",
      "Heure": "7h30 - 20h30",
      "Cycle": "De jour uniquement",
      "status": "en cours",
      "pace": "5:30 min/km",
    },
    /*{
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
    },*/
  ];
  // mise en place du filtrage des activités en fonction du bouton sélectionné
  List<Map<String, dynamic>> get filteredActivities {
    if (_selectedIndex == 2) {
      return activities;
    }
    return activities.where((activity) {
      return activity["status"] == categories[_selectedIndex];
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color((0xffffffff)),
      // mise en place de la appbar et du titre
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(10.h),
        child: AppBar(backgroundColor: Color(0xffffffff)),
      ),
      // debut de corps de la page
      body: Padding(
        padding: EdgeInsets.only(left: 10.w, right: 10.w),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.only(top: 10.h),
                child: Center(
                  child: Text(
                    "PHARMACIES",
                    style: Theme.of(context).textTheme.titleLarge!.copyWith(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w700,
                      color: const Color.fromRGBO(118, 170, 70, 1.0),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 30.h),
              //mise en place des boutons
              SizedBox(
                // mise place du conteneur pour les boutons et la liste des activités
                height: 40.h,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  itemCount: categories.length,
                  separatorBuilder: (context, index) => SizedBox(width: 10.w),
                  itemBuilder: (context, index) {
                    bool isSelected = _selectedIndex == index;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedIndex = index;
                        });
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        padding: EdgeInsets.symmetric(
                          horizontal: 20.w,
                          vertical: 8.h,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected ? Colors.green : Colors.grey[200],
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color:
                                isSelected ? Colors.green : Colors.grey[200]!,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.shade400,
                              blurRadius: 1,
                              offset: Offset(1, 0),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                categories[index]["icone"],
                                color: isSelected ? Colors.white : Colors.black,
                              ),
                              const SizedBox(width: 5),
                              Text(
                                categories[index]["Nom"],
                                style: TextStyle(
                                  fontSize: 16,
                                  color:
                                      isSelected ? Colors.white : Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              // espacement
              const SizedBox(height: 30),
              // liste des activites
              Expanded(
                child:
                    filteredActivities.isEmpty
                        ? const Center(
                          child: Text(
                            "Aucune activité disponible",
                            style: TextStyle(fontSize: 18, color: Colors.grey),
                          ),
                        )
                        : ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          itemCount: filteredActivities.length,
                          itemBuilder: (context, index) {
                            final activity = filteredActivities[index];
                            return Activitypharma(activity: activity);
                          },
                        ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

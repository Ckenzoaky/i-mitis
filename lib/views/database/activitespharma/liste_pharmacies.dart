import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'pharmacie_service.dart';

class ListePharmacies extends StatefulWidget {
  const ListePharmacies({super.key});

  @override
  State<ListePharmacies> createState() => _ListePharmaciesState();
}

class _ListePharmaciesState extends State<ListePharmacies> {
  final PharmacieService service = PharmacieService();

  late Future<List<Map<String, dynamic>>> pharmacies;

  @override
  void initState() {
    super.initState();
    pharmacies = service.getPharmacies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color((0xffffffff)),
      appBar: AppBar(
        backgroundColor: Color((0xffffffff)),
        title: Center(
          child: Text(
            'Liste des Pharmacies',
            style: Theme.of(context).textTheme.titleLarge!.copyWith(
              fontSize: 22.sp,
              color: Color.fromRGBO(118, 170, 70, 1.0),
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),

      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: pharmacies,

        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            debugPrint('Erreur Pharmacies : ${snapshot.error}');
            debugPrint('Stack trace : ${snapshot.stackTrace}');
            return Center(
              child: Text(
                'Erreur : ${snapshot.error}',
                style: TextStyle(color: Colors.red),
                textAlign: TextAlign.center,
              ),
            );
          }
          final liste = snapshot.data ?? [];

          if (liste.isEmpty) {
            return const Center(
              child: Text(
                'Aucune pharmacie trouvée au Gabon.',
                style: TextStyle(color: Colors.white),
              ),
            );
          }

          return ListView.builder(
            itemCount: liste.length,

            itemBuilder: (context, index) {
              final pharmacie = liste[index];

              return SizedBox(
                height: 220,
                width: double.infinity,
                child: Card(
                  color: const Color(0xFF1C2421),
                  margin: const EdgeInsets.all(15),

                  child: ListTile(
                    leading: const Icon(
                      Icons.local_hospital_outlined,
                      color: Colors.orange,
                      size: 35,
                    ),

                    title: Padding(
                      padding: EdgeInsets.only(top: 5.h, bottom: 5.h),
                      child: Text(
                        pharmacie['nom'],
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    subtitle: Center(
                      child: Column(
                        children: [
                          Text(
                            pharmacie['adresse'],
                            style: const TextStyle(color: Colors.white70),
                          ),
                          SizedBox(height: 3.h),
                          Text(
                            pharmacie['ville'],
                            style: const TextStyle(color: Colors.white70),
                          ),
                          SizedBox(height: 3.h),
                          Text(
                            pharmacie['horaires'],
                            style: const TextStyle(color: Colors.white70),
                          ),
                          SizedBox(height: 3.h),
                          Text(
                            pharmacie['telephone'],
                            style: const TextStyle(color: Colors.white70),
                          ),
                        ],
                      ),
                    ),

                    trailing: const Icon(
                      Icons.location_on,
                      color: Colors.white70,
                      size: 17,
                    ),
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

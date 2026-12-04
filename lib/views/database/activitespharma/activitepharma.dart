import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Activitypharma extends StatelessWidget {
  //mise en place des cartes qui seront affichées
  final Map<String, dynamic> activity;

  const Activitypharma({super.key, required this.activity});

  @override
  Widget build(BuildContext context) {
    return Container(
      //mise en place du conteneur ou y'aura toutes les information de pharmacies
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Color.fromARGB(137, 229, 242, 222),
        borderRadius: BorderRadius.circular(25.r),
        border: Border.all(color: Colors.white, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Mise en place du nom de la pharmacie
          Row(
            children: [
              RichText(
                text: TextSpan(
                  children: [
                    // Nom de la pharmacies
                    TextSpan(
                      text: activity["Nom"],
                      style: Theme.of(context).textTheme.titleLarge!.copyWith(
                        fontWeight: FontWeight.w700,
                        color: Color(0xff333333),
                        fontSize: 20.sp,
                      ),
                    ),
                  ],
                ),
              ),
              //espacement egale
              const Spacer(),
              // icon de localisation
              Icon(
                Icons.fmd_good_sharp,
                color: Color.fromRGBO(44, 170, 99, 1),
                size: 20.sp,
              ),
            ],
          ),
          // espacement entre le nom et l'adresse de la pharmacie
          SizedBox(height: 3.h),
          // Mise en place de l'adresse de la pharmacie
          Text(
            activity["Adresse"],
            style: Theme.of(context).textTheme.titleMedium!.copyWith(
              fontWeight: FontWeight.w700,
              color: Color(0xff333333),
              fontSize: 16.sp,
            ),
          ),
          SizedBox(height: 15.h),
          // Mise en place de l'heure et du cycle de la pharmacie
          Row(
            children: [
              // Heure d'ouverture et de fermeture de la pharmacies
              Text(
                activity["Heure"],
                style: Theme.of(context).textTheme.titleMedium!.copyWith(
                  fontWeight: FontWeight.w700,
                  color: Color(0xff333333),
                  fontSize: 16.sp,
                ),
              ),
              const Spacer(),
              const Icon(
                Icons.timer_outlined,
                color: Color.fromRGBO(44, 170, 99, 1),
                size: 20,
              ),
            ],
          ),
          // mise en place du clycle de la pharmacie jour ou nuit avec l'icone du soleil ou de la lune
          SizedBox(height: 5.h),
          Row(
            children: [
              // Heure d'ouverture et de fermeture de la pharmacies
              Text(
                activity["Cycle"],
                style: Theme.of(context).textTheme.titleMedium!.copyWith(
                  fontWeight: FontWeight.w700,
                  color: Color(0xff333333),
                  fontSize: 16.sp,
                ),
              ),
              const Spacer(),
              const Icon(Icons.sunny, size: 20, color: Colors.amber),
              const SizedBox(height: 20),
            ],
          ),
        ],
      ),
    );
  }
}

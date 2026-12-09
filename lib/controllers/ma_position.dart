import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UserInfo extends StatelessWidget {
  const UserInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 10.w),
      child: Container(
        //re-organisation de la localisaton de l'utilisateurs
        decoration: BoxDecoration(
          //mise en place du conteneur, bodure et la couleur
          borderRadius: BorderRadius.circular(10.0.r),
          color: Color.fromARGB(137, 229, 242, 222),
          boxShadow: [
            BoxShadow(
              color: Color.fromARGB(103, 229, 242, 222),
              blurRadius: 2,
              offset: Offset(1, 3),
            ),
          ],
        ),
        // padding pour espacer les elements dans le conteneur
        padding: EdgeInsets.only(left: 10.w, right: 10.w),
        // mise en place de l'interieur du conteneur
        child: ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(
            "VOUS ETES ACTUELLEMENT A,",
            style: Theme.of(context).textTheme.titleSmall!.copyWith(
              fontWeight: FontWeight.w700,
              color: Colors.black45,
              fontSize: 12.sp,
            ),
          ),
          // mise en place de l'emplacement de l'utilisateur avec l'icone de localisation
          subtitle: Row(
            children: [
              Icon(
                Icons.location_on_sharp,
                color: Color.fromRGBO(44, 170, 99, 1),
                size: 18.sp,
              ),
              Text(
                "Akanda, GA",
                style: Theme.of(context).textTheme.titleMedium!.copyWith(
                  fontWeight: FontWeight.w700,
                  color: Color(0xff333333),
                  fontSize: 13.sp,
                ),
              ),
            ],
          ),
          // mise en place de l'icone de localisation pour rediriger vers la page de localisation
          trailing: GestureDetector(
            onTap: () => Navigator.pushNamed(context, '/MyLocalisation'),
            child: Icon(
              Icons.radar,
              color: Color.fromRGBO(44, 170, 99, 1),
              size: 30.sp,
            ),
          ),
        ),
      ),
    );
  }
}

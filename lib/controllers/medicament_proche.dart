import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitis/views/components/styles/size_config.dart';
import 'package:mitis/views/components/styles/style.dart';

class Medicamentproche extends StatelessWidget {
  const Medicamentproche({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    //STACK C'EST POUR SUPERPOSER LES ELEMETS
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: SizeConfig.blockSizeVertical! * 1,
      ),
      child: Stack(
        //MISE EN PLACE DU CONTENEUR OU IL Y'AURA LES INFOMATION DU DOCTEUR
        alignment: Alignment.bottomRight,
        children: [
          Container(
            margin: const EdgeInsets.fromLTRB(10, 0, 10, 0),
            padding: EdgeInsets.fromLTRB(0, 10, 0, 20),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Color(0xff107838),
              borderRadius: BorderRadius.circular(18.0.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade400,
                  blurRadius: 5,
                  offset: Offset(1, 4),
                ),
              ],
            ),
            //mise en place des texte et images du medecins du mois
            //la classe row et expanded permettent de mettre les elemets les uns a cotes des autres dans un meme conteneur
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Padding(
                    padding: EdgeInsets.only(
                      left: SizeConfig.blockSizeHorizontal! * 5,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Medicaments\npres de chez vous",
                          style: Theme.of(
                            context,
                          ).textTheme.titleLarge!.copyWith(
                            fontWeight: FontWeight.w600,
                            //letterSpacing: 1,
                            color: Color(0xffFFFFFF),
                          ),
                        ),
                        SizedBox(height: SizeConfig.blockSizeVertical! * 1.h),
                        Text(
                          "Votre sante \napporter de main",
                          style: Theme.of(
                            context,
                          ).textTheme.titleLarge!.copyWith(
                            fontWeight: FontWeight.w500,
                            letterSpacing: 1,
                            fontSize: 12.sp,
                            height: 1.h,
                            color: Color(0xffFFFFFF),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      top: SizeConfig.blockSizeVertical! * 1, right: 7.w,
                    ),
                    child: Column(
                      children: [
                        Image.asset(AppStyle.image4),
                        Image.asset(AppStyle.image5),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

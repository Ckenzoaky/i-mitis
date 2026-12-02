import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import 'package:mitis/views/components/styles/size_config.dart';
import 'package:mitis/views/components/styles/style.dart';

class SearchMedical extends StatelessWidget {
  const SearchMedical({super.key});
// mise en place de la barre de recherche pour la page d'accueil
  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Padding(
      //debut de la barre de recherche
      padding: EdgeInsets.only(left: 10.w, right: 10.w),
      child: Row(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(50.0.r)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade400,
                    blurRadius: 2,
                    offset: Offset(1, 2),
                  ),
                ],
              ),
              child: TextFormField(
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.only(
                    left: 20.w,
                    top: 10.h,
                    bottom: 10.h,
                  ),
                  // texte à l'intérieur de la barre de recherche
                  hintText: 'Recherche ...',
                  hintStyle: TextStyle(color: Colors.grey[400]),
                  fillColor: Color(0xf4f6f6ff),
                  filled: true,
                  // bouton de recherche
                  prefixIcon: CupertinoButton(
                    padding: EdgeInsets.zero,
                    onPressed: () {},
                    child: SvgPicture.asset(
                      AppStyle.searchIcon,
                      height: 20.w,
                      width: 20.w,
                      colorFilter: ColorFilter.mode(
                        Colors.grey[400]!,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(50.0.r),
                  ),
                ),
              ),
            ),
          ),
          CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed: () {},
            child: Icon(
              Icons.star_border_rounded,
              size: 26.w,
              color: Color(0xff333333),
            ),
          ),
          CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed: () {},
            child: Icon(
              Icons.notifications_none_rounded,
              size: 26.w,
              color: Color(0xff333333),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: CupertinoButton(
              padding: EdgeInsets.zero,
              onPressed: () {},
              child: Icon(
                Icons.shopping_cart_outlined,
                size: 26.w,
                color: Color(0xff333333),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

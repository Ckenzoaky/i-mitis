import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mitis/views/components/styles/size_config.dart';
import 'package:mitis/views/components/styles/style.dart';
import 'package:mitis/views/database/datamedicament/catalog_card.dart';

class SearchDoctor extends StatelessWidget {
  const SearchDoctor({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: SizeConfig.blockSizeVertical! * 1,
      ),
      child: Padding(
        //mise en place des deux boutons
        padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
        child: TextFormField(
          decoration: InputDecoration(
            contentPadding: EdgeInsets.only(left: 20),
            //texte a l'interieur de la barre de recherche
            hintText: 'Nom du docteur ou la specialite',
            fillColor: CatalogCard.colorcarte,
            filled: true,
            // bouton de recherche
            suffixIcon: CupertinoButton(
              onPressed: () {},
              child: Icon(Icons.search)
            ),
            // bouton pour le filtrage
            border: OutlineInputBorder(
              borderSide: BorderSide.none,
              borderRadius: BorderRadius.circular(50.0.r),
            ),
          ),
        ),
      ),
    );
  }
}

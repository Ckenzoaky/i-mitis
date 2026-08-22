import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mitis/controllers/search_city.dart';
import 'package:mitis/views/components/styles/style.dart';

class SearchRegion extends StatefulWidget {
  const SearchRegion({super.key});

  @override
  State<SearchRegion> createState() => _SearchRegionState();
}

class _SearchRegionState extends State<SearchRegion> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: Text(
          'Votre ville',
          style: GoogleFonts.nunito(
            fontSize: 20.sp,
            fontWeight: FontWeight.w800,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Color(0xff107838),
        leading: IconButton(
          icon: Center(
            child: SvgPicture.asset(
              AppStyle.backIcon,
              color: Color(0xffFFFFFF),
              height: 50.h,
            ),
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(vertical: 7.h),
        children: [
          Column(),
          SizedBox(height: 5.h),
          Column(children: [SearchCity()]),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mitis/controllers/search_pharmacy.dart';
import 'package:mitis/views/components/styles/style.dart';

class Pharmacy extends StatefulWidget {
  const Pharmacy({super.key});

  @override
  State<Pharmacy> createState() => _PharmacyState();
}

class _PharmacyState extends State<Pharmacy> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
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
        title: Text(
          'Votre localisation',
          style: GoogleFonts.nunito(
            fontSize: 20.sp,
            fontWeight: FontWeight.w800,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Color(0xff107838),
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(vertical: 7.h),
        children: [
          Column(),
          SizedBox(height: 5.h),
          Column(children: [SearchPharmacy()]),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitis/views/components/bot/go_catalog.dart';
import 'package:mitis/views/components/bot/my_elevated_button.dart';
import 'package:mitis/views/components/styles/size_config.dart';
import 'package:mitis/views/components/styles/style.dart';

class MeilleurServiceMedical extends StatefulWidget {
  const MeilleurServiceMedical({super.key});

  @override
  State<MeilleurServiceMedical> createState() => _MeilleurServiceMedicalState();
}

class _MeilleurServiceMedicalState extends State<MeilleurServiceMedical> {
  final PageController _pageController = PageController(viewportFraction: 1);
  int _currentPage = 0;

  final List<String> _images = [
    AppStyle.image2,
    AppStyle.image4,
    AppStyle.image5,
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: SizeConfig.blockSizeVertical! * 2,
      ),
      child: Stack(
        alignment: Alignment.bottomRight,
        children: [
          SizedBox(
            width: double.infinity,
            height: 220.h,
            child: Column(
              children: [
                PageView.builder(
                  controller: _pageController,
                  itemCount: _images.length,
                  onPageChanged:
                      (index) => setState(() => _currentPage = index),
                  itemBuilder: (context, index) {
                    return Container(
                      margin: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                      padding: EdgeInsets.fromLTRB(0, 20, 0, 20),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 242, 244, 245),
                        borderRadius: BorderRadius.circular(15.0.r),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.shade300,
                            blurRadius: 3,
                            offset: Offset(1, 2),
                          ),
                        ],
                      ),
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
                                    "Recherche rapide des medicaments",
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleLarge!.copyWith(
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xff333333),
                                    ),
                                  ),
                                  Text(
                                    "Au Gabon",
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleLarge!.copyWith(
                                      fontWeight: FontWeight.w800,
                                      color: Color(0xffe1ac18),
                                    ),
                                  ),
                                  SizedBox(
                                    height: SizeConfig.blockSizeVertical! * 3,
                                  ),
                                  GoCatalog(
                                    text: "Voir les catalogues",
                                    onTap: () {},
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(
                                top: SizeConfig.blockSizeVertical! * 1,
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12.r),
                                child: Image.asset(
                                  _images[index],
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    _images.length,
                    (i) => Container(
                      margin: EdgeInsets.symmetric(horizontal: 3.w),
                      width: _currentPage == i ? 10.w : 6.w,
                      height: _currentPage == i ? 10.w : 6.w,
                      decoration: BoxDecoration(
                        color:
                            _currentPage == i
                                ? AppStyle.primarySwatch
                                : Colors.grey.shade400,
                        shape: BoxShape.circle,
                      ),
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

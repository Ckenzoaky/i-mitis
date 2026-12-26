import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mitis/views/components/styles/style.dart';

class PharmacieTabBar extends StatelessWidget {
  final TabController controller;

  const PharmacieTabBar({super.key, required this.controller});

  // Construction de chaque onglet
  Widget _buildTab(IconData icon, String titre, int index) {
    return Tab(
      height: 45.h,
      child: SizedBox(
        width: 100.w,
        height: 40.h,
        child: AnimatedBuilder(
          animation: controller,
          builder: (context, child) {
            final bool selectionne = controller.index == index;

            return Container(
              width: double.infinity,
              height: double.infinity,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(50.r),
                boxShadow:
                    selectionne
                        ? []
                        : [
                          BoxShadow(
                            color: AppStyle.lightGrey,
                            blurRadius: 1,
                            offset: const Offset(1, 0),
                          ),
                        ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, size: 22.sp),
                  SizedBox(width: 6.w),
                  Text(
                    titre,
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight:
                          selectionne ? FontWeight.w800 : FontWeight.w600,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        splashFactory: NoSplash.splashFactory,
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        hoverColor: Colors.transparent,
      ),
      child: Material(
        color: Colors.transparent,
        child: TabBar(
          controller: controller,
          isScrollable: true,
          tabAlignment: TabAlignment.start,

          // Supprimer les effets au toucher
          splashFactory: NoSplash.splashFactory,
          overlayColor: WidgetStateProperty.all(Colors.transparent),
          // Transition de l'indicateur
          indicatorAnimation: TabIndicatorAnimation.elastic,
          dividerColor: Colors.transparent,
          indicatorColor: Colors.transparent,

          labelColor: AppStyle.white,
          unselectedLabelColor: AppStyle.greyText,

          labelStyle: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w800),

          unselectedLabelStyle: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w800,
          ),
          labelPadding: EdgeInsets.symmetric(horizontal: 3.w),
          indicatorWeight: 2,
          indicatorSize: TabBarIndicatorSize.tab,
          indicator: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: AppStyle.greyText.withValues(alpha: 0.5),
                blurRadius: 3,
                offset: const Offset(0, 1),
              ),
            ],
            color: AppStyle.textesImportantIcones,
            borderRadius: BorderRadius.circular(50.r),
          ),

          indicatorPadding: EdgeInsets.symmetric(
            vertical: 5.h,
            horizontal: 1.w,
          ),

          tabs: [
            _buildTab(Icons.list, 'Toutes', 0),
            _buildTab(Icons.near_me, 'Proches', 1),
            _buildTab(Icons.access_time, 'Ouvertes', 2),
            _buildTab(Icons.nights_stay_sharp, 'De garde', 3),
          ],
        ),
      ),
    );
  }
}

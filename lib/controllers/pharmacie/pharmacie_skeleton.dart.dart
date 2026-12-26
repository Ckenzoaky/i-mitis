
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';
import 'package:mitis/views/components/styles/style.dart';

class PharmacieSkeleton extends StatelessWidget {
  final int nombreCartes;

  const PharmacieSkeleton({
    super.key,
    this.nombreCartes = 3,
  });

  Widget _ligneSkeleton(double largeur) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 5.h),
      child: Row(
        children: [
          Container(
            height: 28.h,
            width: 34.w,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(50.r),
            ),
          ),
          SizedBox(width: 15.w),
          Expanded(
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: largeur,
              child: Container(
                height: 13.h,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8.r),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _carteSkeleton() {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: 15.w,
        vertical: 5.h,
      ),
      padding: EdgeInsets.all(15.w),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: AppStyle.lightGrey,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: AppStyle.greyText.withValues(alpha: 0.08),
            blurRadius: 3,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,
        period: const Duration(milliseconds: 1500),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // En-tête
            Row(
              children: [
                Container(
                  height: 38.h,
                  width: 38.w,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15.r),
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Container(
                    height: 16.h,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                ),
                SizedBox(width: 35.w),
              ],
            ),

            SizedBox(height: 12.h),

            // Séparateur
            Container(
              height: 1,
              color: Colors.white,
            ),

            SizedBox(height: 15.h),

            // Informations
            _ligneSkeleton(0.85),
            _ligneSkeleton(0.60),
            _ligneSkeleton(0.75),
            _ligneSkeleton(0.45),
            _ligneSkeleton(0.65),
            _ligneSkeleton(0.50),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.only(
        top: 10.h,
        bottom: 20.h,
      ),
      itemCount: nombreCartes,
      itemBuilder: (context, index) {
        return _carteSkeleton();
      },
    );
  }
}

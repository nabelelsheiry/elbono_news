
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

class SourcesLoadingWidget extends StatelessWidget {
  const SourcesLoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer.zone(
      child: SizedBox(
        height: 50.h,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          itemCount: 5,
          separatorBuilder: (context, index) =>
              SizedBox(width: 20.w),
          itemBuilder: (context, index) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                // Source Name
                Bone(
                  width: (index == 0 ? 90 : 75).w,
                  height: 18.h,
                  borderRadius: BorderRadius.circular(4.r),
                ),

                SizedBox(height: 10.h),

                // Selected Source Indicator
                // Bone(
                //   width: (index == 0 ? 90 : 75).w,
                //   height: 3.h,
                //   borderRadius: BorderRadius.circular(4.r),
                // ),
              ],
            );
          },
        ),
      ),
    );
  }
}


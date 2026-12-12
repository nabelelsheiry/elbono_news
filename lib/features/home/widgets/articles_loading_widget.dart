
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ArticlesLoadingWidget extends StatelessWidget {
  const ArticlesLoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer.zone(
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.symmetric(
          horizontal: 16.w,
          vertical: 12.h,
        ),
        itemCount: 5,
        separatorBuilder: (context, index) =>
            SizedBox(height: 16.h),
        itemBuilder: (context, index) {
          return Container(
            padding: EdgeInsets.all(8.r),
            decoration: BoxDecoration(
              border: Border.all(
                color: Colors.grey,
                width: 1,
              ),
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Article Image
                Bone(
                  width: double.infinity,
                  height: 190.h,
                  borderRadius: BorderRadius.circular(12.r),
                ),

                SizedBox(height: 12.h),

                // Article Title
                Bone.text(words: 10),

                SizedBox(height: 8.h),

                Bone.text(words: 7),

                SizedBox(height: 12.h),

                // Author and Published Time
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Bone.text(words: 4),
                    Bone.text(words: 2),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

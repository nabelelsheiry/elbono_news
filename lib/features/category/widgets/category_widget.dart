import 'package:elbono_news/core/healpers/app_colors.dart';
import 'package:elbono_news/core/healpers/app_text_styles.dart';
import 'package:elbono_news/features/category/models/category_model.dart';
import 'package:flutter/material.dart';

class CategoryWidget extends StatelessWidget {
  const CategoryWidget({
    super.key,
    required this.categoryName,
    this.onTap,
  });

  final String categoryName;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final bool isRtl = Directionality.of(context) == TextDirection.rtl;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color cardBackgroundColor = isDark ? AppColors.white : AppColors.black;
    final Color cardTextColor = isDark ? AppColors.black : AppColors.white;
    final Color pillBackgroundColor =
        isDark ? AppColors.black.withValues(alpha: 0.5) : AppColors.white.withValues(alpha: 0.5);
    final Color pillTextColor = isDark ? AppColors.white : AppColors.black;
    final Color circleBackgroundColor =
        isDark ? AppColors.black : AppColors.white;
    final Color circleIconColor = isDark ? AppColors.white : AppColors.black;

    final String imagePath = CategoryModel.imageForCategory(
      categoryName,
      isDark: isDark,
    );

    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Container(
          height: 196,
          width: double.infinity,
          color: cardBackgroundColor,
          child: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(
                  imagePath,
                  fit: BoxFit.cover,
                ),
              ),
              Align(
                alignment:
                    isRtl ? Alignment.centerRight : Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 16,
                  ),
                  child: Directionality(
                    textDirection: TextDirection.ltr,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 3,left: 3),
                          child: Text(
                            categoryName,
                            style: AppTextStyles.sectionTitle.copyWith(
                              fontSize: 28,
                              color: cardTextColor,
                            ),
                          ),
                        ),
                        _ViewAllPill(
                          isRtl: isRtl,
                          pillBackgroundColor: pillBackgroundColor,
                          pillTextColor: pillTextColor,
                          circleBackgroundColor: circleBackgroundColor,
                          circleIconColor: circleIconColor,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ViewAllPill extends StatelessWidget {
  const _ViewAllPill({
    required this.isRtl,
    required this.pillBackgroundColor,
    required this.pillTextColor,
    required this.circleBackgroundColor,
    required this.circleIconColor,
  });

  final bool isRtl;
  final Color pillBackgroundColor;
  final Color pillTextColor;
  final Color circleBackgroundColor;
  final Color circleIconColor;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      // Even cards (isRtl=true) place the text on the right and arrow on the outer right edge.
      // Odd cards (isRtl=false) place the arrow on the outer left edge and text on the right.
      textDirection: isRtl ? TextDirection.ltr : TextDirection.rtl,
      child: Container(
        decoration: BoxDecoration(
          color: pillBackgroundColor,
          borderRadius: BorderRadius.circular(50),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 16, end: 12),
              child: Text(
                'View All',
                style: AppTextStyles.sectionTitle.copyWith(
                  fontSize: 20,
                  color: pillTextColor,
                ),
              ),
            ),
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: circleBackgroundColor,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.arrow_forward_ios,
                size: 18,
                color: circleIconColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

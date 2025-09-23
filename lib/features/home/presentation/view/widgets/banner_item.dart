import 'package:flutter/material.dart';

import '../../../../../core/utils/app_color.dart';
import '../../../../../core/utils/app_text_style.dart';

class BannerItem extends StatelessWidget {
  const BannerItem({
    super.key,
    required this.imagePath,
    required this.title,
    required this.subtitle,
  });

  final String imagePath;

  final String title;

  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 190,
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Stack(
            alignment: AlignmentGeometry.topRight,
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.all(Radius.circular(12)),
                child: Image.asset(
                  imagePath,
                  width: 190,
                  height: 250,
                  fit: BoxFit.cover,
                ),
              ),
              Container(
                width: 42,
                height: 18,
                margin: const EdgeInsets.all(8),
                decoration: const BoxDecoration(
                  color: AppColors.whiteColor,
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.star, color: AppColors.purpleColor, size: 14),
                    SizedBox(width: 2),
                    Text(
                      '5.0',
                      style: AppTextStyles.style12W600SemiBold(
                        context,
                      ).copyWith(color: AppColors.blackColor),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 3),
          Text(title, style: AppTextStyles.style14W700Bold(context)),
          Text(
            subtitle,
            style: AppTextStyles.style12W500Bold(
              context,
            ).copyWith(color: AppColors.greyColor),
          ),
        ],
      ),
    );
  }
}

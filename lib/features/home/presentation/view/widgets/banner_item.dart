import 'package:flutter/material.dart';

import '../../../../../core/utils/app_color.dart';
import '../../../../../core/utils/app_text_style.dart';

class BannerItem extends StatelessWidget {
  const BannerItem({super.key, required this.imagePath, required this.title, required this.subtitle});
  final String imagePath ;
  final String title ;
  final String subtitle ;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(12)),
            child: Image.asset(
              imagePath   ,
              width: 200,
              height: 250,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(height: 3),
          Text(
            title    ,
            style: AppTextStyles.style14W700Bold(context),
          ),
          Text(
            subtitle     ,
            style: AppTextStyles.style12W500Bold(
              context,
            ).copyWith(color: AppColors.greyColor),
          ),
        ],
      ),
    );
  }
}

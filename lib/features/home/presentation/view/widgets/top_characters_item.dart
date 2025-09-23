import 'package:flutter/material.dart';

import '../../../../../core/utils/app_color.dart';
import '../../../../../core/utils/app_text_style.dart';
import '../../../../../generated/assets.dart';

class TopCharactersItem extends StatelessWidget {
  const TopCharactersItem({super.key, required this.imagePath, required this.name, required this.anime});

  final String imagePath ;
  final String name ;
  final String anime ;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 108,
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(1200)),
            child: Image.asset(
           imagePath   ,
              width: 92,
              height: 92,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(height: 3),
          Text( name , style: AppTextStyles.style16W600Bold(context)),
          Text(
        anime     ,
            style: AppTextStyles.style14W600SemiBold(
              context,
            ).copyWith(color: AppColors.greyColor),
          ),
        ],
      ),
    );
  }
}

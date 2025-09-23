import 'package:flutter/material.dart';
import '../../../../../core/utils/app_color.dart';
import '../../../../../core/utils/app_text_style.dart';


class ShowTypeAnimeItem extends StatelessWidget {
  const ShowTypeAnimeItem({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      height: 35,
      decoration: BoxDecoration(
        color: AppColors.darkGreyColor,
        borderRadius: BorderRadius.circular(240),
      ),
      child: Center(
        child: Text(
          title,
          style: AppTextStyles.style12W600SemiBold(
            context,
          ).copyWith(color: AppColors.whiteColor),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/utils/app_color.dart';
import '../../../../../core/utils/app_text_style.dart';

import '../../../../../generated/assets.dart';

class DetailsSectionFromDetailsView extends StatelessWidget {
  const DetailsSectionFromDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Row(
            children: [
              SvgPicture.asset(Assets.imagesEye, width: 20),
              SizedBox(width: 8),
              Text(
                "2.3M views",
                style: AppTextStyles.style13W400(
                  context,
                ).copyWith(color: AppColors.whiteColor),
              ),
            ],
          ),
          Row(
            children: [
              SvgPicture.asset(Assets.imagesHandsClapping, width: 18),
              SizedBox(width: 8),
              Text(
                "2K clap",
                style: AppTextStyles.style13W400(
                  context,
                ).copyWith(color: AppColors.whiteColor),
              ),
            ],
          ),
          Row(
            children: [
              SvgPicture.asset(Assets.imagesSeason, width: 18),
              SizedBox(width: 8),
              Text(
                "4 Seasons",
                style: AppTextStyles.style13W400(
                  context,
                ).copyWith(color: AppColors.whiteColor),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

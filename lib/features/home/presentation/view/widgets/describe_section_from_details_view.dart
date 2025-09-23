import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/utils/app_color.dart';
import '../../../../../core/utils/app_text_style.dart';
import '../../../../../generated/assets.dart';

class DescribeSectionFromDetailsView extends StatelessWidget {
  const DescribeSectionFromDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          SvgPicture.asset(Assets.imagesNar),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              "Demon Slayer: Kimetsu no Yaiba follows Tanjiro, a kind-hearted boy who becomes a demon slayer after his family is slaughtered and his sister is turned into a demon. Experience breathtaking battles, stunning animation, and an emotional journey of courage and hope.",
              style: AppTextStyles.style14W500Medium(
                context,
              ).copyWith(color: AppColors.whiteColor),
            ),
          ),
        ],
      ),
    );
  }
}

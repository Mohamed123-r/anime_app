import 'package:flutter/material.dart';

import '../../../../../core/utils/app_text_style.dart';
import '../../../../../generated/assets.dart';

class HeaderSectionInUpdatePlan extends StatelessWidget {
  const HeaderSectionInUpdatePlan({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Baseline(
          baseline: 100,
          baselineType: TextBaseline.alphabetic,
          child: Text(
            "Upgrade Plan",
            style: AppTextStyles.style22W700Bold(
              context,
            ).copyWith(color: Color(0xff18153F)),
          ),
        ),
        Image.asset(Assets.imagesRocketBoy1, height: 207),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 42.0),
          child: Text(
            "Seamless Anime Experience, Ad-Free.",
            textAlign: TextAlign.center,
            style: AppTextStyles.style24W700Bold(
              context,
            ).copyWith(color: Color(0xff18153F)),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 42.0),
          child: Text(
            "Enjoy unlimited anime streaming without interruptions.",
            textAlign: TextAlign.center,
            style: AppTextStyles.style14W500Medium(
              context,
            ).copyWith(color: Color(0xffAEADB5)),
          ),
        ),
      ],
    );
  }
}

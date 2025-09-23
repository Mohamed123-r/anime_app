


import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/utils/app_color.dart';
import '../../../../../core/utils/app_text_style.dart';

import '../../../../../generated/assets.dart';

class HeaderSectionFromDetailsView extends StatelessWidget {
  const HeaderSectionFromDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomCenter,
      clipBehavior: Clip.none,
      children: [
        Image.asset(
          Assets.imagesDetailsImage,
          width: double.infinity,
          height: 519,
          fit: BoxFit.cover,
        ),
        Positioned(
          bottom: -60,
          child: Image.asset(
            Assets.imagesDetalisTitle,
            width: 193,

            fit: BoxFit.cover,
          ),
        ),
      ],
    );
  }
}

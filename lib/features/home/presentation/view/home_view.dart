import 'package:anime_app/core/utils/app_text_style.dart';
import 'package:anime_app/features/home/presentation/view/widgets/home_view_body.dart';
import 'package:anime_app/generated/assets.dart';
import 'package:flutter/material.dart';

import '../../../../core/utils/app_color.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.whiteColor, AppColors.backgroundColor],
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
        ),
      ),
      child: HomeViewBody(),
    );
  }
}







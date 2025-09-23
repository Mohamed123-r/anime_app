import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';

import '../../../../../core/utils/app_color.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../generated/assets.dart';
import '../../../../upgrade_plan/presentation/view/upgrade_plan_view.dart';

class BottomNavBarFromDetailsView extends StatelessWidget {
  const BottomNavBarFromDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: Color(0xFF16103C)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            CustomButton(
              isMinWidth: true,
              title: 'preview',
              icon: Assets.imagesSolarStopwatch,
              color: AppColors.darkGreyColor,
              onPressed: () {
                PersistentNavBarNavigator.pushNewScreen(
                  context,
                  screen: UpgradePlanView(),
                  withNavBar: false,
                  pageTransitionAnimation:
                  PageTransitionAnimation.cupertino,
                );
              },
            ),
            CustomButton(
              isMinWidth: true,
              title: 'Watch Now',
              icon: Assets.imagesEye,
              onPressed: () {
                PersistentNavBarNavigator.pushNewScreen(
                  context,
                  screen: UpgradePlanView(),
                  withNavBar: false,
                  pageTransitionAnimation:
                  PageTransitionAnimation.cupertino,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:anime_app/core/utils/app_text_style.dart';
import 'package:anime_app/core/widgets/custom_button.dart';
import 'package:anime_app/features/upgrade_plan/presentation/view/widgets/plans_section_in_update_plan.dart';
import 'package:flutter/material.dart';

import '../../../../../core/utils/app_color.dart';
import '../../../../../generated/assets.dart';
import 'header_section_in_update_plan.dart';

class UpdatePlanViewBody extends StatelessWidget {
  const UpdatePlanViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.whiteColor, Color(0xffD3D6FF)],
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
        ),
      ),
      child: Stack(
        children: [
          Image.asset(Assets.imagesStar3, height: 188),
          Positioned(
            top: 150,
            right: 0,
            child: Image.asset(Assets.imagesStar2, height: 188),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              children: [
                HeaderSectionInUpdatePlan(),
                SizedBox(height: 42),
                PlansSectionInUpdatePlan(),
                SizedBox(height: 42),
                CustomButton(title: "Continue", onPressed: () {}),
              ],
            ),
          ),
          Positioned(
            right: 32,
            child: Baseline(
              baseline: 105,
              baselineType: TextBaseline.alphabetic,
              child: CircleAvatar(
                radius: 14,
                backgroundColor: AppColors.whiteColor,
                child: InkWell(
                  child: Icon(Icons.close, color: Color(0xff18153F)),
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

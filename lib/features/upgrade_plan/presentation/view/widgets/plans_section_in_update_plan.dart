
import 'package:anime_app/features/upgrade_plan/presentation/view/widgets/plan_Item.dart';
import 'package:flutter/material.dart';


class PlansSectionInUpdatePlan extends StatefulWidget {
  const PlansSectionInUpdatePlan({super.key});

  @override
  State<PlansSectionInUpdatePlan> createState() =>
      _PlansSectionInUpdatePlanState();
}

class _PlansSectionInUpdatePlanState extends State<PlansSectionInUpdatePlan> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        PlanItem(
          isSelected: selectedIndex == 0,
          onTap: () {
            setState(() {
              selectedIndex = 0;
            });
          },
          planName: "Basic Plan",
          planPrice: "\$9.99",
        ),
        SizedBox(height: 16),
        PlanItem(
          isSelected: selectedIndex == 1,
          onTap: () {
            setState(() {
              selectedIndex = 1;
            });
          },
          planName: "Standard Plan",
          planPrice: "\$19.99",
        ),
      ],
    );
  }
}

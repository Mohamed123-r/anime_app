
import 'package:anime_app/core/utils/app_text_style.dart';
import 'package:anime_app/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';

import '../../../../../core/utils/app_color.dart';
import '../../../../../generated/assets.dart';



class PlanItem extends StatelessWidget {
  const PlanItem({
    super.key,
    required this.isSelected,
    required this.onTap,
    required this.planName,
    required this.planPrice,
  });

  final bool isSelected;
  final VoidCallback onTap;
  final String planName;
  final String planPrice;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 100,
        decoration: BoxDecoration(
          color: isSelected ? Color(0xff18153F) : AppColors.whiteColor,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 10,
              offset: Offset(0, 5),
            ),
          ],
        ),
        child: Center(
          child: ListTile(
            leading: Image.asset(
              Assets.imagesFolders,
              width: 100,
              height: 100,
              fit: BoxFit.cover,
            ),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  planName,
                  style: AppTextStyles.style16W600Bold(context).copyWith(
                    color: isSelected
                        ? AppColors.whiteColor
                        : Color(0xff18153F),
                  ),
                ),
                Row(
                  children: [
                    Text(
                      planPrice,
                      style: AppTextStyles.style14W700Bold(context).copyWith(
                        color: isSelected
                            ? AppColors.whiteColor
                            : Color(0xff18153F),
                      ),
                    ),
                    Text(
                      " /Month",
                      style: AppTextStyles.style14W700Bold(context).copyWith(
                        color: isSelected
                            ? Color(0xffA49AD8)
                            : Color(0xffA49AD8),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            subtitle: Text(
              "Include Family Sharing",
              style: AppTextStyles.style12W600SemiBold(context).copyWith(
                color: isSelected ? Color(0xffA49AD8) : Color(0xffAEADB5),
              ),
            ),
            trailing: CircleAvatar(
              radius: 13,
              backgroundColor: Color(0xff3E3A6D),

              child: CircleAvatar(
                radius: 12,
                backgroundColor: isSelected
                    ? Color(0xff3E3A6D)
                    : AppColors.whiteColor,
                child: isSelected
                    ? Icon(Icons.check, color: AppColors.blackColor, size: 18)
                    : SizedBox(),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

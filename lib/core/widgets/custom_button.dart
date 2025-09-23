import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../utils/app_color.dart';
import '../utils/app_text_style.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.title,
    required this.icon,
    this.color = AppColors.purpleColor2,
    this.isMinWidth = false,
  });

  final String title;

  final String icon;

  final Color color;

  final bool isMinWidth;

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: () {},
      minWidth: isMinWidth ? 160 : MediaQuery.of(context).size.width,
      height: 44,
      color: color,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Row(
        children: [
          SvgPicture.asset(icon),
          SizedBox(width: 8),
          Text(
            title,
            style: AppTextStyles.style14W600SemiBold(
              context,
            ).copyWith(color: AppColors.whiteColor),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../../../../../core/utils/app_color.dart';
import '../../../../../core/utils/app_text_style.dart';

class CategoryButtonItem extends StatelessWidget {
  const CategoryButtonItem({super.key, required this.title, required this.onPressed, required this.color, required this.textColor});


  final String title ;
  final VoidCallback onPressed ;
  final Color color  ;
  final Color textColor  ;

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      elevation: 0,
      color: color ,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: Colors.black12),
      ),
      minWidth: 0,
      height: 30,
      onPressed: onPressed ,
      child: Text(
        title  ,
        style: AppTextStyles.style14W700Bold(
          context,
        ).copyWith(color: textColor ),
      ),
    );
  }
}

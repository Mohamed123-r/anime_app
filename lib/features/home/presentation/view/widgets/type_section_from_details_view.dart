import 'package:anime_app/features/home/presentation/view/widgets/show_type_anime_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/utils/app_color.dart';
import '../../../../../core/utils/app_text_style.dart';

import '../../../../../generated/assets.dart';

class TypeSectionFromDetailsView extends StatelessWidget {
  const TypeSectionFromDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 12,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ShowTypeAnimeItem(title: 'Dark Fantasy'),
        ShowTypeAnimeItem(title: 'Action'),
        ShowTypeAnimeItem(title: 'Adventure'),
      ],
    );
  }
}

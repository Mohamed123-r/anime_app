import 'package:anime_app/core/utils/app_color.dart';
import 'package:anime_app/core/utils/app_text_style.dart';
import 'package:anime_app/features/home/presentation/view/widgets/bottom_nav_bar_from_details_view.dart';
import 'package:anime_app/features/home/presentation/view/widgets/details_view_body.dart';
import 'package:anime_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/widgets/custom_button.dart';

class DetailsView extends StatelessWidget {
  const DetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: Color(0xFF16103C),
        systemNavigationBarIconBrightness: Brightness.light,
      ),

      child: Scaffold(
        bottomNavigationBar: BottomNavBarFromDetailsView(),
        body: DetailsViewBody(),
      ),
    );
  }
}

import 'package:anime_app/core/utils/app_text_style.dart';
import 'package:anime_app/features/home/presentation/view/home_view.dart';
import 'package:anime_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';

import '../../../../core/utils/app_color.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  final PersistentTabController _controller = PersistentTabController(
    initialIndex: 0,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: PersistentTabView(
        navBarStyle: NavBarStyle.style7,
        context,
        controller: _controller,
        screens: [
          HomeView(),
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.whiteColor, AppColors.backgroundColor],
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
              ),
            ),
          ),
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.whiteColor, AppColors.backgroundColor],
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
              ),
            ),
          ),
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.whiteColor, AppColors.backgroundColor],
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
              ),
            ),
          ),
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.whiteColor, AppColors.backgroundColor],
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
              ),
            ),
          ),
        ],
        items: [
          buildPersistentBottomNavBarItem(
            context: context,
            title: "Home",
            icon: Assets.imagesHome2,
          ),
          buildPersistentBottomNavBarItem(
            context: context,
            title: "Collections",
            icon: Assets.imagesGroup,
          ),
          buildPersistentBottomNavBarItem(
            context: context,
            title: "Search",
            icon: Assets.imagesSearchNormal,
          ),
          buildPersistentBottomNavBarItem(
            context: context,
            title: "Language",
            icon: Assets.imagesLanguage,
          ),
          buildPersistentBottomNavBarItem(
            context: context,
            title: "Settings",
            icon: Assets.imagesSetting,
          ),
        ],
      ),
    );
  }

  PersistentBottomNavBarItem buildPersistentBottomNavBarItem({
    required BuildContext context,
    required String title,
    required String icon,
  }) {
    return PersistentBottomNavBarItem(
      icon: SvgPicture.asset(icon , color: AppColors.whiteColor),
      inactiveIcon: SvgPicture.asset(icon, color: AppColors.greyColor),
      title: title,
      textStyle: AppTextStyles.style14W600SemiBold(context),
      activeColorPrimary: AppColors.purpleColor,
      activeColorSecondary: AppColors.whiteColor,
    );
  }
}

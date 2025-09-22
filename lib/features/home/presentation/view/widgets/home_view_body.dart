import 'package:anime_app/features/home/presentation/view/widgets/top_characters_item.dart';
import 'package:flutter/material.dart';

import '../../../../../core/utils/app_text_style.dart';
import '../../../../../generated/assets.dart';
import 'banner_item.dart';
import 'build_list_view_horizontal.dart';
import 'category_button_item.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topRight,
      children: [
        Image.asset(Assets.imagesStar1, width: 220),
        SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 24,
                ),
                child: Text(
                  'Where Anime Comes Alive',
                  style: AppTextStyles.style24W700Bold(context),
                ),
              ),
              SizedBox(
                height: 30,
                child: BuildListViewHorizontal(
                  itemCount: 10,
                  itemBuilder: CategoryButtonItem(
                    title: 'All',
                    onPressed: () {},
                  ),
                ),
              ),
              SizedBox(height: 24),
              SizedBox(
                height: 290,
                child: BuildListViewHorizontal(
                  itemCount: 10,
                  itemBuilder: const BannerItem(
                    imagePath: Assets.imagesBaner1,
                    title: 'Detective Conan',
                    subtitle: 'Mystery',
                  ),
                ),
              ),
              SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  'Top Characters',
                  style: AppTextStyles.style24W700Bold(context),
                ),
              ),
              SizedBox(height: 24),
              SizedBox(
                height: 150,
                child: BuildListViewHorizontal(
                  itemCount: 10,
                  itemBuilder: const TopCharactersItem(),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

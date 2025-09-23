import 'package:anime_app/core/utils/app_color.dart';
import 'package:anime_app/features/home/presentation/view/widgets/top_characters_item.dart';
import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';

import '../../../../../core/utils/app_text_style.dart';
import '../../../../../generated/assets.dart';
import '../details_view.dart';
import 'banner_item.dart';

import 'category_button_item.dart';

class HomeViewBody extends StatefulWidget {
  HomeViewBody({super.key});

  @override
  State<HomeViewBody> createState() => _HomeViewBodyState();
}

class _HomeViewBodyState extends State<HomeViewBody> {
  final List<String> categories = [
    'All',
    'Popular',
    'Trending',
    'New Releases',
    'Top Rated',
    'Upcoming',
    'Action',
    'Adventure',
    'Fantasy',
    'Sci-Fi',
  ];

  final List bannerData = [
    {
      'imagePath': Assets.imagesBaner1,
      'title': 'Naruto',
      'subtitle': 'The Journey of a Ninja',
    },
    {
      'imagePath': Assets.imagesBanner2,
      'title': 'Hunter x Hunter',
      'subtitle': 'Adventure',
    },
    {
      'imagePath': Assets.imagesBanner3,
      'title': 'Dragon Ball Z',
      'subtitle': 'Action',
    },
  ];

  final List topCharacters = [
    {'imagePath': Assets.imagesGon, 'name': 'Gon', 'anime': 'Hunter x Hunter'},
    {'imagePath': Assets.imagesNaruto, 'name': 'Naruto', 'anime': 'Naruto'},
    {'imagePath': Assets.imagesLuffy, 'name': 'Luffy', 'anime': 'One Piece'},
    {'imagePath': Assets.imagesGon, 'name': 'Gon', 'anime': 'Hunter x Hunter'},
    {'imagePath': Assets.imagesNaruto, 'name': 'Naruto', 'anime': 'Naruto'},
    {'imagePath': Assets.imagesLuffy, 'name': 'Luffy', 'anime': 'One Piece'},
  ];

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
              SizedBox(height: 44),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  'Where Anime Comes Alive',
                  style: AppTextStyles.style24W700Bold(context),
                ),
              ),
              SizedBox(height: 12),
              SizedBox(
                height: 30,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: 10,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.only(
                        left: index == 0 ? 12 : 0,
                        right: index == 9 ? 12 : 0,
                      ),
                      child: CategoryButtonItem(
                        title: categories[index],
                        color: index == 0
                            ? AppColors.purpleColor
                            : AppColors.whiteColor,
                        textColor: index == 0
                            ? AppColors.whiteColor
                            : AppColors.purpleColor,
                        onPressed: () {},
                      ),
                    );
                  },
                  separatorBuilder: (BuildContext context, int index) {
                    return SizedBox(width: 12);
                  },
                ),
              ),
              SizedBox(height: 24),
              SizedBox(
                height: 290,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: bannerData.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.only(
                        left: index == 0 ? 12 : 0,
                        right: index == bannerData.length - 1 ? 12 : 0,
                      ),
                      child: InkWell(
                        onTap: () {
                          PersistentNavBarNavigator.pushNewScreen(
                            context,
                            screen: DetailsView(),
                            withNavBar: false,
                            pageTransitionAnimation:
                                PageTransitionAnimation.cupertino,
                          );
                        },
                        borderRadius: BorderRadius.circular(12),
                        child: BannerItem(
                          imagePath: bannerData[index]['imagePath'],
                          title: bannerData[index]['title'],
                          subtitle: bannerData[index]['subtitle'],
                        ),
                      ),
                    );
                  },
                  separatorBuilder: (BuildContext context, int index) {
                    return SizedBox(width: 12);
                  },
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
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: topCharacters.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.only(
                        left: index == 0 ? 12 : 0,
                        right: index == topCharacters.length - 1 ? 12 : 0,
                      ),
                      child: TopCharactersItem(
                        imagePath: topCharacters[index]['imagePath'],
                        name: topCharacters[index]['name'],
                        anime: topCharacters[index]['anime'],
                      ),
                    );
                  },
                  separatorBuilder: (BuildContext context, int index) {
                    return SizedBox(width: 12);
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

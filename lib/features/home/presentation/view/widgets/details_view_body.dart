

import 'package:anime_app/features/home/presentation/view/widgets/type_section_from_details_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/utils/app_color.dart';
import '../../../../../core/utils/app_text_style.dart';

import '../../../../../generated/assets.dart';
import 'describe_section_from_details_view.dart';
import 'details_section_from_details_view.dart';
import 'header_section_from_details_view.dart';

class DetailsViewBody extends StatelessWidget {
  const DetailsViewBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(Assets.imagesDetailsBackground),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      HeaderSectionFromDetailsView(),
                      SizedBox(height: 74),
                      TypeSectionFromDetailsView(),
                      SizedBox(height: 16),
                      Divider(
                        color: AppColors.darkGreyColor,
                        indent: 32,
                        endIndent: 32,
                        thickness: 1,
                      ),
                      DetailsSectionFromDetailsView(),

                      Divider(
                        color: AppColors.darkGreyColor,
                        indent: 32,
                        endIndent: 32,
                        thickness: 1,
                      ),

                      DescribeSectionFromDetailsView(),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            top: 40,
            left: 16,
            child: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Icon(Icons.arrow_back_ios, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}

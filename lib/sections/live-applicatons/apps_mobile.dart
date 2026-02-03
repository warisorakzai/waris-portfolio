import 'package:azixkhan/utils/apps_utils.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:azixkhan/configs/configs.dart';
import 'package:azixkhan/widget/custom_text_heading.dart';
import 'package:azixkhan/widget/project_card.dart';

class AppsMobileTab extends StatelessWidget {
  const AppsMobileTab({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Column(
      children: [
        const CustomSectionHeading(
          text: "\nAvailable Apps",
        ),
        const CustomSectionSubHeading(
          text:
              "Here are a few apps that I worked on, which are available on the App Store and Google Play Store :)\n\n",
        ),
        CarouselSlider.builder(
          itemCount: AppsUtils.titles.length,
          itemBuilder: (BuildContext context, int itemIndex, int i) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 15.0),
            child: ProjectCard(
              projectIcon: AppsUtils.icons[i],
              projectLink: AppsUtils.links[i],
              projectTitle: AppsUtils.titles[i],
              projectDescription: AppsUtils.description[i],
              isClickable: false,
            ),
          ),
          options: CarouselOptions(
            height: height * 0.4,
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 5),
            enlargeCenterPage: true,
            autoPlayCurve: Curves.fastOutSlowIn,
            autoPlayAnimationDuration: const Duration(milliseconds: 800),
            enableInfiniteScroll: false,
          ),
        ),
        Space.y!,
        // SizedBox(
        //   height: AppDimensions.normalize(14),
        //   width: AppDimensions.normalize(50),
        //   child: OutlinedButton(
        //     onPressed: () => openURL(StaticUtils.gitHub),
        //     child: Text(
        //       'See More',
        //       style: AppText.l1b,
        //     ),
        //   ),
        // )
      ],
    );
  }
}

import 'package:azixkhan/utils/apps_utils.dart';
import 'package:flutter/material.dart';
import 'package:azixkhan/configs/configs.dart';
import 'package:azixkhan/widget/custom_text_heading.dart';
import 'package:azixkhan/widget/project_card.dart';

class AppsDesktop extends StatefulWidget {
  const AppsDesktop({super.key});

  @override
  State<AppsDesktop> createState() => _AppsDesktopState();
}

class _AppsDesktopState extends State<AppsDesktop> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: Space.h!,
      child: Column(
        children: [
          const CustomSectionHeading(
            text: "\nAvailable Apps",
          ),
          const CustomSectionSubHeading(
            text:
                "Here are a few apps that I worked on, which are available on the App Store and Google Play Store :)\n\n",
          ),
          Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            runSpacing: AppDimensions.normalize(10),
            children: AppsUtils.titles
                .asMap()
                .entries
                .map(
                  (e) => ProjectCard(
                    banner: e.key < AppsUtils.banners.length
                        ? AppsUtils.banners[e.key]
                        : null,
                    projectIcon: AppsUtils.icons[e.key],
                    projectLink: AppsUtils.links[e.key],
                    projectTitle: AppsUtils.titles[e.key],
                    projectDescription: AppsUtils.description[e.key],
                    isClickable: false,
                  ),
                )
                .toList(),
          ),
          Space.y2!,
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
      ),
    );
  }
}

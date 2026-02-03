import 'package:flutter/material.dart';
import 'package:azixkhan/configs/configs.dart';
import 'package:azixkhan/utils/project_utils.dart';
import 'package:azixkhan/widget/custom_text_heading.dart';
import 'package:azixkhan/widget/project_card.dart';

class ProjectsDesktop extends StatefulWidget {
  const ProjectsDesktop({super.key});

  @override
  State<ProjectsDesktop> createState() => _ProjectsDesktopState();
}

class _ProjectsDesktopState extends State<ProjectsDesktop> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: Space.h!,
      child: Column(
        children: [
          const CustomSectionHeading(
            text: "\nOpen Source Projects",
          ),
          const CustomSectionSubHeading(
            text: "Here are few samples of my previous work :)\n\n",
          ),
          Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            runSpacing: AppDimensions.normalize(10),
            children: ProjectUtils.titles
                .asMap()
                .entries
                .map(
                  (e) => ProjectCard(
                    banner: e.key < ProjectUtils.banners.length
                        ? ProjectUtils.banners[e.key]
                        : null,
                    projectIcon: ProjectUtils.icons[e.key],
                    projectLink: ProjectUtils.links[e.key],
                    projectTitle: ProjectUtils.titles[e.key],
                    projectDescription: ProjectUtils.description[e.key],
                    isClickable: false,
                  ),
                )
                .toList(),
          ),
          Space.y2!,
        ],
      ),
    );
  }
}

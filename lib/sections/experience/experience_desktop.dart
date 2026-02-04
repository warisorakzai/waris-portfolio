part of 'experience.dart';

class ExperienceDesktop extends StatelessWidget {
  const ExperienceDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: Space.h,
      child: Column(
        children: [
          const CustomSectionHeading(
            text: "\nExperience",
          ),
          const CustomSectionSubHeading(
            text: "My professional journey\n\n",
          ),
          Space.y1!,
          Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            runSpacing: AppDimensions.normalize(10),
            spacing: AppDimensions.normalize(10),
            children: ExperienceUtils.titles
                .asMap()
                .entries
                .map(
                  (e) => _ExperienceCard(
                    title: ExperienceUtils.titles[e.key],
                    company: ExperienceUtils.company[e.key],
                    duration: ExperienceUtils.duration[e.key],
                    desc: ExperienceUtils.description[e.key],
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

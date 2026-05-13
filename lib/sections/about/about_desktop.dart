import 'package:flutter/material.dart';
import 'package:azixkhan/configs/configs.dart';
import 'package:azixkhan/constants.dart';
import 'package:azixkhan/utils/about_utils.dart';
import 'package:azixkhan/utils/utils.dart';
import 'package:azixkhan/utils/work_utils.dart';
import 'package:azixkhan/widget/about_me_data.dart';
import 'package:azixkhan/widget/community_button.dart';
import 'package:azixkhan/widget/custom_text_heading.dart';
import 'package:azixkhan/widget/tech_widget.dart';

import 'package:universal_html/html.dart' as html;

class AboutDesktop extends StatelessWidget {
  const AboutDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    bool isMobile = width < 900;

    return SingleChildScrollView(
      child: Container(
        width: width,
        padding: Space.h!,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CustomSectionHeading(
              text: '\nAbout Me',
            ),

            const CustomSectionSubHeading(
              text: 'Get to know me :)',
            ),

            Space.y1!,

            /// RESPONSIVE LAYOUT
            isMobile
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// IMAGE
                      Center(
                        child: Image.asset(
                          StaticUtils.coloredPhoto,
                          height: 300,
                          fit: BoxFit.contain,
                        ),
                      ),

                      Space.y1!,

                      /// CONTENT
                      _buildContent(width),
                    ],
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// IMAGE
                      Expanded(
                        child: Center(
                          child: Image.asset(
                            StaticUtils.coloredPhoto,
                            height: height * 0.7,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),

                      Space.x1!,

                      /// CONTENT
                      Expanded(
                        flex: width < 1230 ? 2 : 1,
                        child: _buildContent(width),
                      ),
                    ],
                  ),
          ],
        ),
      ),
    );
  }

  Widget _buildContent(double width) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// WHO AM I
        Text(
          'Who am I?',
          style: AppText.b1!.copyWith(
            color: AppTheme.c!.primary,
          ),
        ),

        Space.y1!,

        /// HEADLINE
        Text(
          AboutUtils.aboutMeHeadline,
          style: AppText.b1b!.copyWith(
            fontFamily: 'Montserrat',
          ),
        ),

        Space.y!,

        /// DETAIL
        Text(
          AboutUtils.aboutMeDetail,
          style: AppText.b2!.copyWith(
            height: 1.8,
            letterSpacing: 1,
            fontFamily: 'Montserrat',
            fontSize: AppDimensions.normalize(5),
          ),
          textAlign: TextAlign.justify,
        ),

        Space.y!,

        Divider(
          color: Colors.grey[800],
          thickness: AppDimensions.normalize(0.5),
        ),

        Space.y!,

        /// TECHNOLOGIES
        Text(
          'Technologies I have worked with:',
          style: AppText.l1!.copyWith(
            color: AppTheme.c!.primary,
          ),
        ),

        Space.y!,

        /// TECH STACK
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: kTools
              .map(
                (e) => ToolTechWidget(
                  techName: e,
                ),
              )
              .toList(),
        ),

        Space.y!,

        Divider(
          color: Colors.grey[800],
          thickness: AppDimensions.normalize(0.5),
        ),

        Space.y!,

        /// PERSONAL INFO
        const Wrap(
          spacing: 40,
          runSpacing: 20,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AboutMeData(
                  data: "Name",
                  information: "Abdul Waris",
                ),
                AboutMeData(
                  data: "Age",
                  information: "24",
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AboutMeData(
                  data: "Email",
                  information: "aw573811@gmail.com",
                ),
                AboutMeData(
                  data: "From",
                  information: "Khyber Pakhtunkhwa, Peshawar, Pakistan",
                ),
              ],
            ),
          ],
        ),

        Space.y1!,

        /// RESUME + SOCIALS
        Wrap(
          spacing: 15,
          runSpacing: 15,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            SizedBox(
              height: AppDimensions.normalize(13),
              width: AppDimensions.normalize(40),
              child: OutlinedButton(
                onPressed: () {
                  html.window.open(
                    StaticUtils.resume,
                    'pdf',
                  );
                },
                child: const Text(
                  "Resume",
                ),
              ),
            ),
            Container(
              color: Colors.grey[900]!,
              width: 40,
              height: 1,
            ),
            ...WorkUtils.logos.asMap().entries.map(
                  (e) => CommunityIconBtn(
                    icon: e.value,
                    link: WorkUtils.communityLinks[e.key],
                    height: WorkUtils.communityLogoHeight[e.key],
                  ),
                ),
          ],
        ),
      ],
    );
  }
}

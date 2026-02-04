import 'package:flutter/material.dart';
import 'package:azixkhan/responsive/responsive.dart';
import 'package:azixkhan/configs/configs.dart';
import 'package:azixkhan/utils/experience_utils.dart';
import 'package:azixkhan/widget/custom_text_heading.dart';
import 'package:provider/provider.dart';
import 'package:azixkhan/provider/app_provider.dart';

part 'experience_desktop.dart';
part 'experience_mobile.dart';
part 'widgets/_experience_card.dart';

class Experience extends StatelessWidget {
  const Experience({super.key});

  @override
  Widget build(BuildContext context) {
    return const Responsive(
      mobile: ExperienceMobile(),
      tablet: ExperienceMobile(),
      desktop: ExperienceDesktop(),
    );
  }
}

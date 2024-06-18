import 'package:flutter/material.dart';
import 'package:azixkhan/responsive/responsive.dart';
import 'package:azixkhan/sections/projects/projects_desktop.dart';
import 'package:azixkhan/sections/projects/projects_mobile.dart';

class Projects extends StatelessWidget {
  const Projects({super.key});

  @override
  Widget build(BuildContext context) {
    return const Responsive(
      mobile: ProjectsMobileTab(),
      tablet: ProjectsMobileTab(),
      desktop: ProjectsDesktop(),
    );
  }
}

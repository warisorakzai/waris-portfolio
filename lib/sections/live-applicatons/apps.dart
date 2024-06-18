import 'package:azixkhan/sections/live-applicatons/apps_desktop.dart';
import 'package:azixkhan/sections/live-applicatons/apps_mobile.dart';
import 'package:flutter/material.dart';
import 'package:azixkhan/responsive/responsive.dart';

class Apps extends StatelessWidget {
  const Apps({super.key});

  @override
  Widget build(BuildContext context) {
    return const Responsive(
      mobile: AppsMobileTab(),
      tablet: AppsMobileTab(),
      desktop: AppsDesktop(),
    );
  }
}

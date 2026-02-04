import 'package:azixkhan/sections/experience/experience.dart';
import 'package:azixkhan/sections/live-applicatons/apps.dart';
import 'package:flutter/material.dart';
import 'package:azixkhan/sections/about/about.dart';
import 'package:azixkhan/sections/contact/contact.dart';
import 'package:azixkhan/sections/home/home.dart';
import 'package:azixkhan/sections/projects/projects.dart';
import 'package:azixkhan/sections/services/services.dart';
import 'package:azixkhan/widget/footer.dart';

class StaticUtils {
  static const String hi = 'assets/hi.gif';

  // photos
  static const String mobilePhoto = 'assets/photos/profile.jpeg';
  static const String coloredPhoto = 'assets/photos/profile.jpeg';
  static const String blackWhitePhoto = 'assets/photos/profile.jpeg';
  static const String colorLightPhoto = 'assets/photos/profile.jpeg';
  static const String profileWithoutBG =
      'assets/photos/profile_without-background.png';

// getting the image on the current theme
  static String getImagePath(Brightness currentTheme) {
    return ThemeUtils.getImagePath(currentTheme);
  }

  // work
  static const String encoder = 'assets/work/encoder.png';
  static const String cusit = 'assets/work/cusit.png';
  static const String tritech = 'assets/work/tritech.png';
  static const String internee = 'assets/work/internee.jpg';
  static const String growintern = 'assets/work/growintern.png';

  // services
  static const String uiux = 'assets/services/ui.png';
  static const String iosdesktop = 'assets/services/ios-desktop.png';
  static const String appDev = 'assets/services/app.png';
  static const String rapid = 'assets/services/rapid.png';
  static const String openSource = 'assets/services/open.png';
  static const String openSourceBlack = 'assets/services/open_b.png';

  static const List<String> socialIconURL = [
    "https://img.icons8.com/metro/208/ffffff/facebook-new--v2.png",
    "https://img.icons8.com/ios-glyphs/480/ffffff/instagram-new.png",
    "https://img.icons8.com/metro/308/ffffff/linkedin.png",
    "https://img.icons8.com/material-rounded/384/ffffff/github.png",
  ];

  static const List<String> socialLinks = [
    "https://www.facebook.com/share/1R5S1p9Nri/",
    "https://www.instagram.com/saad_awan1122",
    "https://www.linkedin.com/in/saad-awan11",
    "https://github.com/SaadKhanAwan",
  ];

  static const String resume =
      'https://drive.google.com/file/d/1ELSOBr8P29-yIKAoLp3JMcMvLtb1sYxO/view?usp=sharing';

  static const String gitHub = 'https://github.com/SaadKhanAwan';
}

class BodyUtils {
  static const List<Widget> views = [
    HomePage(),
    About(),
    Services(),
    Experience(),
    Apps(),
    Projects(),
    Contact(),
    Footer(),
  ];
}

class ThemeUtils {
  static String getImagePath(Brightness currentTheme) {
    return 'assets/photos/profile_without-background.png';
  }
}

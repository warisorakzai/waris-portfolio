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
  static const String mobilePhoto = 'assets/photos/mobile.png';
  static const String coloredPhoto = 'assets/photos/colored.png';
  static const String blackWhitePhoto = 'assets/photos/black-white.png';
  static const String colorLightPhoto = 'assets/photos/color-light.png';

// getting the image on the current theme
  static String getImagePath(Brightness currentTheme) {
    return ThemeUtils.getImagePath(currentTheme);
  }

  // work
  static const String extendztech = 'assets/work/extendztech.jpg';
  static const String encoder = 'assets/work/encoder.png';
  static const String cusit = 'assets/work/cusit.png';
  static const String autop = 'assets/work/autop.jpg';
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
    "https://img.icons8.com/android/480/ffffff/twitter.png",
    "https://img.icons8.com/metro/308/ffffff/linkedin.png",
    "https://img.icons8.com/material-rounded/384/ffffff/github.png",
    "https://img.icons8.com/ios-filled/50/fiverr--v2.png"
  ];

  static const List<String> socialLinks = [
    "https://www.facebook.com/azixkhan55",
    "https://www.instagram.com/azix_khan",
    "https://twitter.com/azix_khan1",
    "https://www.linkedin.com/in/azixkhan",
    "https://github.com/azix-khan",
    "https://www.fiverr.com/azix_khan",
    // "https://profile.indeed.com/p/azizu-lbs8ss0"
  ];

  static const String resume =
      'https://drive.google.com/file/d/10RWY4FA6GZRn1qK35RmD8iDhyc9e5BfM/view?usp=sharing';

  static const String gitHub = 'https://github.com/azix-khan';
}

class BodyUtils {
  static const List<Widget> views = [
    HomePage(),
    About(),
    Services(),
    Apps(),
    Projects(),
    Contact(),
    Footer(),
  ];
}

// image change according to the theme
class ThemeUtils {
  static String getImagePath(Brightness currentTheme) {
    return currentTheme == Brightness.light
        ? 'assets/photos/color-light.png'
        : 'assets/photos/black-white.png';
  }
}

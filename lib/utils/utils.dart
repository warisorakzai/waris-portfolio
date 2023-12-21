import 'package:flutter/material.dart';
import 'package:azixkhan/sections/about/about.dart';
import 'package:azixkhan/sections/contact/contact.dart';
import 'package:azixkhan/sections/home/home.dart';
import 'package:azixkhan/sections/portfolio/portfolio.dart';
import 'package:azixkhan/sections/services/services.dart';
import 'package:azixkhan/widget/footer.dart';

class StaticUtils {
  static const String hi = 'assets/hi.gif';

  // photos
  static const String mobilePhoto = 'assets/photos/mobile.png';
  static const String coloredPhoto = 'assets/photos/colored.png';
  static const String blackWhitePhoto = 'assets/photos/black-white.png';

  // work
  static const String dsc = 'assets/work/dsc.png';
  static const String sastaticket = 'assets/work/st.png';
  static const String university = 'assets/work/cui.png';
  static const String fullterIsb = 'assets/work/flutterIsl.png';

  // services
  static const String uiux = 'assets/services/ui.png';
  static const String blog = 'assets/services/blog.png';
  static const String appDev = 'assets/services/app.png';
  static const String rapid = 'assets/services/rapid.png';
  static const String openSource = 'assets/services/eurowings.png';
  static const String openSourceBlack = 'assets/services/eurowings.png';

  static const List<String> socialIconURL = [
    "https://img.icons8.com/metro/208/ffffff/facebook-new--v2.png",
    "https://img.icons8.com/ios-glyphs/480/ffffff/instagram-new.png",
    "https://img.icons8.com/android/480/ffffff/twitter.png",
    "https://img.icons8.com/metro/308/ffffff/linkedin.png",
    "https://img.icons8.com/material-rounded/384/ffffff/github.png",
    "https://img.icons8.com/ios-filled/50/fiverr--v2.png"
  ];

  static const List<String> socialLinks = [
    "https://www.facebook.com/azix.khan.94",
    "https://www.instagram.com/azix_khan",
    "https://twitter.com/azix_khan1",
    "https://www.linkedin.com/in/azixkhan",
    "https://github.com/azix-khan",
    "https://www.fiverr.com/azix_khan"
  ];

  static const String resume =
      'https://drive.google.com/file/d/1HU2wiy4E13q0f_bmy9vvAqGqlj6BNzCB/view?usp=sharing';

  static const String gitHub = 'https://github.com/azix-khan';
}

class BodyUtils {
  static const List<Widget> views = [
    HomePage(),
    About(),
    Services(),
    Portfolio(),
    Contact(),
    Footer(),
  ];
}

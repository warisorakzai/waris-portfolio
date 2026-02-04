import 'package:azixkhan/animations/entrance_fader.dart';
import 'package:azixkhan/configs/app.dart';
import 'package:azixkhan/configs/configs.dart';
import 'package:azixkhan/provider/app_provider.dart';
import 'package:azixkhan/provider/drawer_provider.dart';
import 'package:azixkhan/provider/scroll_provider.dart';
import 'package:azixkhan/responsive/responsive.dart';
import 'package:azixkhan/utils/navbar_utils.dart';
import 'package:azixkhan/utils/utils.dart';
import 'package:azixkhan/widget/navbar_actions_button.dart';
import 'package:azixkhan/widget/navbar_logo.dart';
import 'package:provider/provider.dart';

import 'package:universal_html/html.dart' as html;
import 'package:flutter/material.dart';
import 'package:azixkhan/constants.dart';
import 'package:azixkhan/widget/arrow_on_top.dart';

part 'widgets/_navbar_desktop.dart';
part 'widgets/_mobile_drawer.dart';
part 'widgets/_body.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  @override
  Widget build(BuildContext context) {
    App.init(context);
    final drawerProvider = Provider.of<DrawerProvider>(context);

    return Scaffold(
      key: drawerProvider.key,
      extendBodyBehindAppBar: true,
      backgroundColor: Theme.of(context).brightness == Brightness.light
          ? Colors.transparent
          : null,
      drawer: !Responsive.isDesktop(context) ? const _MobileDrawer() : null,
      body: Container(
        decoration: Theme.of(context).brightness == Brightness.light
            ? const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFFFFF8E1),
                    Color(0xFFE1F5FE),
                    Color(0xFFF3E5F5),
                  ],
                ),
              )
            : null,
        child: SafeArea(
          child: Stack(
            children: [
              const _Body(),
              const ArrowOnTop(),
              Responsive.isTablet(context) || Responsive.isMobile(context)
                  ? const _NavBarTablet()
                  : const _NavbarDesktop(),
            ],
          ),
        ),
      ),
    );
  }
}

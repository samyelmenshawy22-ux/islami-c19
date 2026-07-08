import 'package:flutter/material.dart';
import 'package:islami_c19_prod/models/tab_info.dart';
import 'package:islami_c19_prod/utils/app_colors.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int selectedIndex = 0;
  List<TabInfo> tabs = [
    TabInfo(
      iconPath: "assets/images/quran_ic.png",
      backgroundImage: "assets/images/back_home_image.png",
      content: Container(),
      label: "Quran",
    ),
    TabInfo(
      iconPath: "assets/images/hadeeth_ic.png",
      backgroundImage: "assets/images/back_home_image.png",
      content: Container(),
      label: "Hadeeth",
    ),
    TabInfo(
      iconPath: "assets/images/sebha_ic.png",
      backgroundImage: "assets/images/back_home_image.png",
      content: Container(),
      label: "Sebha",
    ),
    TabInfo(
      iconPath: "assets/images/radio_ic.png",
      backgroundImage: "assets/images/back_home_image.png",
      content: Container(),
      label: "Radio",
    ),
    TabInfo(
      iconPath: "assets/images/time_ic.png",
      backgroundImage: "assets/images/back_home_image.png",
      content: Container(),
      label: "Time",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: NavigationBar(
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        selectedIndex: selectedIndex,
        backgroundColor: AppColors.primary,
        labelBehavior: NavigationDestinationLabelBehavior.onlyShowSelected,
        indicatorColor: AppColors.darkBrown.withValues(alpha: .6),
        labelTextStyle: WidgetStateProperty.all(TextStyle(color: Colors.white)),
        destinations: List.generate(
          tabs.length,
          (index) => NavigationDestination(
            icon: ImageIcon(AssetImage(tabs[index].iconPath)),
            label: tabs[index].label,

            selectedIcon: ImageIcon(
              AssetImage(tabs[index].iconPath),
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}

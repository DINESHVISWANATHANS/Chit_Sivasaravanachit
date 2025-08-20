import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sivasaravanachit/home/view/history_page.dart';
import 'package:sivasaravanachit/home/view/home_page.dart';
import 'package:sivasaravanachit/home/view/live_auction_List.dart';
import 'package:sivasaravanachit/home/view/mychit_page.dart';
import 'package:sivasaravanachit/utils/constants.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NavigationController());
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xffFFF6DA),
      bottomNavigationBar: Obx(
        () => Padding(
          padding: EdgeInsets.symmetric(horizontal: size.width * 0.01,vertical: 2),
          child: Container(
            height: size.height * 0.068,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(size.width * 0.06),
              color: Colors.white,
              border: Border.all(color: maincolor, width: 1.5),
            ),
            child: Padding(
              padding: EdgeInsets.all(size.width * 0.02),
              child: NavigationBarTheme(
                data: NavigationBarThemeData(
                  labelTextStyle: MaterialStateProperty.all(AppTextStyles.bottom(context)),
                ),
                child: NavigationBar(
                  // height: size.height * 0.05,
                  elevation: 0,
                  selectedIndex: controller.selectedIndex.value,
                  backgroundColor: Colors.white,
                  onDestinationSelected: (index) =>
                      controller.selectedIndex.value = index,
                  indicatorColor: maincolor,
                  indicatorShape: const CircleBorder(),
                  destinations: const [
                    NavigationDestination(
                      icon: ImageIcon(
                        color: maincolor,
                        AssetImage('assets/image/home_1.png'),
                      ),
                      selectedIcon: ImageIcon(
                        color: Colors.white,
                        AssetImage('assets/image/home_1.png'),
                      ),
                      label: 'Home',
                    ),
                    NavigationDestination(
                      icon: ImageIcon(
                        color: maincolor,
                        AssetImage('assets/image/chit_1.png'),
                      ),
                      selectedIcon: ImageIcon(
                        color: Colors.white,
                        AssetImage('assets/image/chit_2.png'),
                      ),
                      label: 'My Chit',
                    ),
                    NavigationDestination(
                      icon: ImageIcon(
                        color: maincolor,
                        AssetImage('assets/image/live_action_1.png'),
                      ),
                      selectedIcon: ImageIcon(
                        color: Colors.white,
                        AssetImage('assets/image/live_action_2.png'),
                      ),
                      label: 'Live Auction',
                    ),
                    NavigationDestination(
                      icon: ImageIcon(
                        color: maincolor,
                        AssetImage('assets/image/history_1.png'),
                      ),
                      selectedIcon: ImageIcon(
                        color: Colors.white,
                        AssetImage('assets/image/history_1.png'),
                      ),
                      label: 'History',
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      body: Obx(() => controller.screen[controller.selectedIndex.value]),
    );
  }
}

class NavigationController extends GetxController {
  final Rx<int> selectedIndex = 0.obs;

  final List<Widget> screen = [
    const HomePage(),
    const MychitPage(),
    const LiveAuctionList(),
    const HistoryPage(),
  ];
}

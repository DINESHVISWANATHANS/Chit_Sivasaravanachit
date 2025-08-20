import 'package:flutter/material.dart';
import 'package:sivasaravanachit/components/history_page.dart';
import 'package:sivasaravanachit/home/view/Profile_page.dart';
import 'package:sivasaravanachit/home/view/bottom_nav_bar.dart';
import 'package:sivasaravanachit/home/view/chit_page.dart';
import 'package:sivasaravanachit/home/view/home_page.dart';
import 'package:sivasaravanachit/home/view/live_auction.dart';
import 'package:sivasaravanachit/home/view/live_auction_List.dart';
import 'package:sivasaravanachit/home/view/login/intro_page.dart';
import 'package:sivasaravanachit/home/view/login/login_page.dart';
import 'package:sivasaravanachit/home/view/login/mobile_otp.dart';
import 'package:sivasaravanachit/home/view/mychit_page.dart';
import 'package:sivasaravanachit/home/view/notificationpage.dart';
import 'package:sivasaravanachit/home/view/setting_page.dart';
import 'package:sivasaravanachit/home/view/termsandconditions.dart';
import 'package:sivasaravanachit/home/view/update_page.dart';
import 'package:sivasaravanachit/home/view/verification_page.dart';

class PageRouter {
  void profile(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ProfilePage()),
    );
  }

  void verification(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => VerificationPage()),
    );
  }

  void chitPage(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ChitPage()),
    );
  }

  void liveauction(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => LiveAuction()),
    );
  }

  void bottomNavBar(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => BottomNavBar()),
    );
  }

  void mobileotp(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => MobileOtp()),
    );
  }

  void notification(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => NotificationPage()),
    );
  }

  void settingsPage(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => SettingPage()),
    );
  }

  void updatePage(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => UpdatePage()),
    );
  }

  void termsandconditions(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => Termsandconditions()),
    );
  }

  void introPage(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => IntroPage()),
    );
  }

  void loginPage(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => LoginPage()),
    );
  }

  void homePage(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => HomePage()),
    );
  }

  void mychitPage(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => MychitPage()),
    );
  }

  void liveactionPage(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => LiveAuctionList()),
    );
  }

  void historyPage(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => HistoryPage()),
    );
  }
}

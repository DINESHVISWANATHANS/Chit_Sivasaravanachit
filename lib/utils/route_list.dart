import 'package:flutter/material.dart';
import 'package:sivasaravanachit/home/view/Profile_page.dart';
import 'package:sivasaravanachit/home/view/bottom_nav_bar.dart';
import 'package:sivasaravanachit/home/view/chit_page.dart';
import 'package:sivasaravanachit/home/view/home_page.dart';
import 'package:sivasaravanachit/home/view/live_auction.dart';
import 'package:sivasaravanachit/home/view/login/intro_page.dart';
import 'package:sivasaravanachit/home/view/login/login_page.dart';
import 'package:sivasaravanachit/home/view/login/mobile_otp.dart';
import 'package:sivasaravanachit/home/view/notificationpage.dart';
import 'package:sivasaravanachit/home/view/setting_page.dart';
import 'package:sivasaravanachit/home/view/termsandconditions.dart';
import 'package:sivasaravanachit/home/view/update_page.dart';
import 'package:sivasaravanachit/home/view/verification_page.dart';
import 'package:sivasaravanachit/home/view/walk%20through/walkthrough.dart';

Map<String, WidgetBuilder> router={
    '/home': (context) => const HomePage(),
    '/profile': (context) => const ProfilePage(),
    '/verification': (context) => const VerificationPage(),
    '/chitpage': (context) => const ChitPage(),
    '/liveauction': (context) => const LiveAuction(),
    '/BottomNavBar': (context) => const BottomNavBar(),
    '/mobileotp': (context) =>  MobileOtp(),
    '/notification': (context) => const NotificationPage(),
    '/SettingsPage': (context) => const SettingPage(),
    '/UpdatePage': (context) => const UpdatePage(),
    '/Termsandconditions': (context) => const Termsandconditions(),
    '/IntroPage': (context) => const IntroPage(),
    '/LoginPage': (context) => const LoginPage(),
    '/Walkthrough': (context) => const Walkthrough(),
  };
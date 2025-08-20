import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:sivasaravanachit/home/view/bottom_nav_bar.dart';
import 'package:sivasaravanachit/home/view/login/intro_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Check if the user is logged in
  final bool isLoggedIn = await checkLoggedInStatus();

  runApp(MyApp(isLoggedIn: isLoggedIn));
}

Future<bool> checkLoggedInStatus() async {
  final secureStorage = FlutterSecureStorage();
  String? status = await secureStorage.read(key: 'isLoggedIn');
  return status == 'true';
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;

  const MyApp({Key? key, required this.isLoggedIn}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Siva Saravana',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff2AA644)),
        useMaterial3: true,
      ),
      // Directly pass the initial route based on login state
      home: isLoggedIn ? BottomNavBar() : IntroPage(),
      // home:BottomNavBar()
    );
  }
}

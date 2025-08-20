import 'package:flutter/material.dart';
import 'package:sivasaravanachit/utils/constants.dart';
import 'package:sivasaravanachit/utils/router_function.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    PageRouter page=PageRouter();

    return Scaffold(
      body: Container(
        height: size.height,
        width: size.width,
        decoration: BoxDecoration(
            gradient: LinearGradient(
                begin: Alignment.bottomRight,
                end: Alignment.topLeft,
                colors: [
              Color(0xffFFF6DA),
              Colors.white,
            ])),
        child: Column(
          children: [
            SizedBox(
              height: size.height * 0.10,
            ),
            Row(
              children: [
                SizedBox(
                  width: size.width * 0.1,
                ),
                SizedBox(
                  height: size.height * 0.15,
                  width: size.width * 0.5,
                  child: Image.asset(
                    'assets/image/welcome_chit.png',
                    fit: BoxFit.contain,
                  ),
                )
              ],
            ),
            SizedBox(
              height: size.height * 0.05,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                    height: size.height * 0.3,
                    width: size.height * 0.3,
                    child: Image.asset('assets/image/chit_img.png'))
              ],
            ),
            SizedBox(
              height: size.height * 0.1,
            ),
            Column(
              children: [
                GestureDetector(
                  onTap:()=> page.loginPage(context),
                  child: Container(
                    height: 50,
                    width: size.width * 0.7,
                    decoration: BoxDecoration(
                      color: maincolor,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Center(
                      child: Text(
                        'Login',
                        style: AppTextStyles.login_1(context),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Text(
                  '(or)',
                  style: AppTextStyles.login_2(context),
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  height: 50,
                  width: size.width * 0.7,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: maincolor)),
                  child: Center(
                    child: Text(
                      'Enquiry',
                      style: AppTextStyles.login_3(context),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

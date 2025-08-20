import 'package:flutter/material.dart';
import 'package:sivasaravanachit/utils/constants.dart';
import 'package:sivasaravanachit/utils/router_function.dart';

class SettingPage extends StatelessWidget {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    PageRouter page=PageRouter();
    return Scaffold(
      appBar: buildAppBar(context),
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
            builderlistitem(
                size, 'assets/image/update-check.png', 'Update', () {
                  page.updatePage(context);
                },context),
            builderlistitem(
                size, 'assets/image/Frame.png', 'Delete User Data', () {},context),
          ],
        ),
      ),
    );
  }

  Column builderlistitem(
      Size size, String image, String title, VoidCallback function,BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  SizedBox(
                    height: 25,
                    width: 25,
                    child: Image.asset(
                      image,
                      fit: BoxFit.fill,
                    ),
                  ),
                  SizedBox(
                    width: 20,
                  ),
                  Text(
                    title,
                    style: AppTextStyles.mychit_1(context),
                  )
                ],
              ),
              Icon(
                Icons.arrow_forward_ios,
                color: maincolor,
                size: 20,
              )
            ],
          ),
        ),
        SizedBox(
          height: 5,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Container(
            height: 1,
            width: size.width,
            color: maincolor,
          ),
        )
      ],
    );
  }

  AppBar buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      leading: GestureDetector(
        onTap: (){
          Navigator.pop(context);
        },
        child: Icon(
          Icons.arrow_back_ios_new,
          color: maincolor,
        ),
      ),
      title: Text('Setting', style: AppTextStyles.appBartitile(context)),
      actions: [
        // SizedBox(
        //   height: 50,
        //   width: 50,
        //   child: Lottie.asset('assets/lottie/whatsapp.json'),
        // ),
        const SizedBox(width: 10),
      ],
    );
  }
}

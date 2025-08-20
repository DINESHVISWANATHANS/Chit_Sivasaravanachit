import 'package:flutter/material.dart';
import 'package:sivasaravanachit/utils/constants.dart';

class UpdatePage extends StatelessWidget {
  const UpdatePage({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(
            Icons.arrow_back_ios_new,
            color: maincolor,
          ),
        ),
        title: Text(
          'Update',
          style: AppTextStyles.appBartitile(context),
        ),
      ),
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
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                height: size.height * 0.2,
              ),
              SizedBox(
                height: 150,
                width: 150,
                child: Image.asset(
                    'assets/image/fluent--phone-update-checkmark.png'),
              ),
              Text(
                'New Update is Available! ',
                style: AppTextStyles.kycpage_1(context),
              ),
              SizedBox(
                height: 20,
              ),
              SizedBox(
                height: 60,
                width: 235,
                child: Text('Update your application to the latest version',
                textAlign: TextAlign.center,
                style: AppTextStyles.login_4(context),
                ),
              ),
              SizedBox(
                height: 200,
                width: 380,
                child: Text('A brand new version of the chit soft app is available in the play store please update your app to use all of amazing features! ',
                textAlign: TextAlign.center,
                style: AppTextStyles.kycpage_1(context),
                ),
              ),
              SizedBox(
                height: size.height * 0.1,
              ),
              Container(
                height: 50,
                width: size.width*0.8,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: maincolor
                ),
                child: Center(child: Text('Update',
                style: AppTextStyles.mychit_4(context),
                ),),
              )
            ],
          ),
        ),
      ),
    );
  }
}

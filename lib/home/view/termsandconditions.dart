import 'package:flutter/material.dart';
import 'package:sivasaravanachit/utils/constants.dart';

class Termsandconditions extends StatelessWidget {
  const Termsandconditions({super.key});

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
          'Terms & Conditions',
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
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 50),
            child: Column(
              children: [
                SizedBox(
                  height: 10,
                ),
                Row(
                  children: [
                    Container(
                      width: 4,
                      height: 4,
                      color: Colors.black,
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Text(
                      'Data safety',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.fontinhome_1(context),
                    )
                  ],
                ),
                SizedBox(
                  height: 20,
                ),
                Text(
                  'The developer of ChitSoft provides information on how they collect and share data. Data privacy and security practices may vary based on age, region, and use. ',
                  style: AppTextStyles.kycpage_1(context),
                ),
                SizedBox(
                  height: 20,
                ),
                Row(
                  children: [
                    Container(
                      width: 4,
                      height: 4,
                      color: Colors.black,
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Text(
                      'Terms of service',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.fontinhome_1(context),
                    ),
                  ],
                ),
                SizedBox(
                  height: 20,
                ),
                Text(
                  'The terms of service for a service may be found on the service\'s Application. The terms of service may be updated, changed, or replaced at the discretion of the service provider. ',
                  style: AppTextStyles.kycpage_1(context),
                ),
                SizedBox(
                  height: 20,
                ),
                Row(
                  children: [
                    Container(
                      width: 4,
                      height: 4,
                      color: Colors.black,
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Text(
                      'Acceptance of terms',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.fontinhome_1(context),
                    ),
                  ],
                ),
                SizedBox(
                  height: 20,
                ),
                Text(
                  'Users must read and agree to the terms and conditions to access the service or Application. Users who do not agree to the terms and conditions should not access the Application or register for membership.',
                  style: AppTextStyles.kycpage_1(context),
                ),
                SizedBox(
                  height: 20,
                ),
                Text(
                  'Chit funds are legal in India and are regulated by the Chit Funds Act of 1962. The act governs the registration and management of chit funds ',
                  style: AppTextStyles.kycpage_1(context),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

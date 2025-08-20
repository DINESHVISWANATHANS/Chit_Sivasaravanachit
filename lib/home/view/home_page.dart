import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:sivasaravanachit/components/advertisement_part.dart';
import 'package:sivasaravanachit/home/respository/api_functions.dart';
import 'package:sivasaravanachit/utils/constants.dart';
import 'package:sivasaravanachit/utils/router_function.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    PageRouter page = PageRouter();
    AIPCalling api = AIPCalling();
    bool isSavingSelected = true;
    bool isFlexiSelected = false;
    bool isQuickSelected = false;

    void resetSelection() {
      isSavingSelected = false;
      isFlexiSelected = false;
      isQuickSelected = false;
    }

    return Container(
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
      child: Scaffold(
          appBar: buildAppBar(context, page),
          drawer: Drawer(
            backgroundColor: Colors.white,
            child: ListView(
              children: [
                Container(
                  height: 50,
                  color: Colors.white,
                  child: Row(
                    children: [
                      SizedBox(
                        width: 20,
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      Text(
                        'Siva Saravana Chit',
                        style: AppTextStyles.appBartitile(context),
                      )
                    ],
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                builderlistitem(size, 'assets/image/home_1.png', 'Home',
                    () => page.homePage(context), context),
                builderlistitem(size, 'assets/image/chit_1.png', 'My Chit',
                    () => page.mychitPage(context), context),
                builderlistitem(
                    size,
                    'assets/image/live_action_2.png',
                    'Live Auction',
                    () => page.liveactionPage(context),
                    context),
                builderlistitem(size, 'assets/image/history_1.png', 'History',
                    () => page.historyPage(context), context),
                SizedBox(
                  height: 20,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Divider(
                    color: maincolor,
                    height: 2,
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                builderlistitem(size, 'assets/image/iconamoon_profile.png',
                    'Profile', () => page.profile(context), context),
                builderlistitem(size, 'assets/image/uiw_verification.png',
                    'Verfication', () => page.verification(context), context),
                builderlistitem(
                    size, 'assets/image/solar_settings-broken.png', 'Settings',
                    () {
                  page.settingsPage(context);
                }, context),
                builderlistitem(size, 'assets/image/iconoir_notes.png',
                    'Terms & Condiction', () {
                  page.termsandconditions(context);
                }, context),
                builderlistitem(size, 'assets/image/Frame_1.png', 'Referrals',
                    () {
                  _showreferrals(context);
                }, context),
                builderlistitem(
                    size, 'assets/image/hugeicons_logout-02.png', 'Logout', () {
                  _showlogout(context, api);
                }, context),
              ],
            ),
          ),
          body: SingleChildScrollView(
            child: Container(
              decoration: BoxDecoration(
                  gradient: LinearGradient(
                      begin: Alignment.bottomRight,
                      end: Alignment.topLeft,
                      colors: [
                    Color(0xffFFF6DA),
                    Colors.white,
                  ])),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: RichText(
                      text: TextSpan(
                          style: AppTextStyles.fontinMychit_1(context),
                          children: [
                            TextSpan(text: 'Welcome to '),
                            TextSpan(
                                text: 'Siva Saravana Chit ',
                                style: AppTextStyles.fontinMychit_2(context)),
                            TextSpan(text: '!')
                          ]),
                    ),
                  ),
                  FutureBuilder(
                    future: api.imagepart(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return SizedBox(
                          height: size.height * 0.3,
                          width: size.width,
                          child: Center(
                            child: CircularProgressIndicator(
                              color: maincolor,
                            ),
                          ),
                        );
                      } else if (snapshot.hasError) {
                        return Center(
                          child: Text('Error: ${snapshot.error}'),
                        );
                      } else if (!snapshot.hasData ||
                          snapshot.data == null ||
                          snapshot.data!.slides == null) {
                        return Center(
                          child: Text('No data available'),
                        );
                      } else {
                        final data = snapshot.data;
                        // Make sure to check and cast the data correctly
                        final slides = data!.slides;
                        if (slides is List<String>) {
                          return AdvertisementPart(
                            size: size,
                            urlImage:
                                slides, // Now it's a non-null List<String>
                          );
                        } else {
                          return Center(child: Text('Invalid data format'));
                        }
                      }
                    },
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 20,
                      ),
                      GestureDetector(
                        onTap: () => page.chitPage(context),
                        child: Container(
                          height: 40,
                          width: size.width * 0.4,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(25),
                              border: Border.all(width: 1, color: maincolor)),
                          child: Center(
                            child: Text(
                              'View Chit Plans',
                              style: AppTextStyles.fontinMychit_3(context),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 50,
                        width: 50,
                        child: Center(
                          child: Transform.rotate(
                            angle: 200,
                            child:
                                Lottie.asset('assets/lottie/Animation_5.json'),
                          ),
                        ),
                      )
                    ],
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  SizedBox(
                    height: size.height * 0.17,
                    width: size.width,
                    child: Stack(
                      children: [
                        Positioned(
                          bottom: 0,
                          left: size.width * 0.07,
                          child: Container(
                            height: size.height * 0.15,
                            width: size.width * 0.85,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30),
                                border: Border.all(
                                    color: primarycolor, width: 1.5)),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                _plansPart(
                                  size,
                                  'assets/lottie/Animation_1.json',
                                  'Smart Savings Scheme',
                                  isSavingSelected,
                                  context,
                                  () {
                                    setState(() {
                                      resetSelection();
                                      isSavingSelected = true;
                                    });
                                  },
                                ),
                                _plansPart(
                                    size,
                                    'assets/lottie/Animation_2.json',
                                    'Flexi Cash',
                                    isFlexiSelected,
                                    context,() {
                                    setState(() {
                                      resetSelection();
                                      isFlexiSelected = true;
                                    });
                                  },),
                                _plansPart(
                                  size,
                                  'assets/lottie/Animation_3.json',
                                  'Quick Cash',
                                  isQuickSelected,
                                  context,() {
                                    setState(() {
                                      resetSelection();
                                      isQuickSelected = true;
                                    });
                                  },
                                ),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          left: size.width * 0.37,
                          top: 0,
                          child: Container(
                            height: size.height * 0.04,
                            width: size.width * 0.3,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: maincolor,
                            ),
                            child: Center(
                              child: Text(
                                'Fund Calculator',
                                style: AppTextStyles.fontinMychit_5(context),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  SizedBox(
                      height: size.height * 0.05,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          SizedBox(
                            width: size.width * 0.5,
                            child: Center(
                              child: Text(
                                'Investment Amount',
                                style: AppTextStyles.fontinMychit_4(context),
                              ),
                            ),
                          ),
                          SizedBox(
                            width: size.width * 0.4,
                            child: TextFormField(
                              keyboardType: TextInputType.number,
                              textAlign: TextAlign.start,
                              decoration: InputDecoration(
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(color: maincolor),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(color: maincolor),
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderSide: BorderSide(color: maincolor),
                                  ),
                                  focusedErrorBorder: OutlineInputBorder(
                                    borderSide: BorderSide(color: maincolor),
                                  ),
                                  hintText: '100,000',
                                  hintStyle:
                                      AppTextStyles.inputtextform(context),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(25),
                                  )),
                            ),
                          )
                        ],
                      )),
                  SizedBox(
                    height: size.height * 0.04,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: size.width * 0.5,
                          child: Center(
                            child: Text(
                              '(Or)',
                              style: AppTextStyles.fontinMychit_4(context),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: size.width * 0.4,
                          child: Center(
                            child: Text(
                              'Enter values in multiples of Lakhs (min-1Lakh to max-1Crore)',
                              textAlign: TextAlign.center,
                              style: AppTextStyles.inputdowntext(context),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                      height: size.height * 0.05,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: size.width * 0.5,
                            child: Center(
                              child: Text(
                                'EMI Amount',
                                style: AppTextStyles.fontinMychit_4(context),
                              ),
                            ),
                          ),
                          SizedBox(
                            width: size.width * 0.4,
                            child: TextFormField(
                              keyboardType: TextInputType.number,
                              textAlign: TextAlign.start,
                              decoration: InputDecoration(
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(color: maincolor),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(color: maincolor),
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderSide: BorderSide(color: maincolor),
                                  ),
                                  focusedErrorBorder: OutlineInputBorder(
                                    borderSide: BorderSide(color: maincolor),
                                  ),
                                  hintText: '100,000',
                                  hintStyle:
                                      AppTextStyles.inputtextform(context),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(25),
                                  )),
                            ),
                          )
                        ],
                      )),
                  SizedBox(
                    height: 5,
                  ),
                  SizedBox(
                    height: size.height * 0.15,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                                height: size.height * 0.15,
                                width: size.width * 0.45,
                                child: Lottie.asset(
                                    'assets/lottie/Animation_6.json'))
                          ],
                        ),
                        SizedBox(
                          height: size.height * 0.15,
                          width: size.width * 0.42,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Row(
                                    children: [
                                      SizedBox(
                                        width: 8,
                                      ),
                                      SizedBox(
                                        width: size.width * 0.4,
                                        child: Center(
                                          child: Text(
                                            'Enter values in multiples of Lakhs (min-1Lakh to max-1Crore)',
                                            textAlign: TextAlign.center,
                                            style: AppTextStyles.inputdowntext(
                                                context),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 20,
                              ),
                              Container(
                                height: 50,
                                width: 150,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(25),
                                    color: maincolor),
                                child: Center(
                                  child: Text(
                                    'ENTER',
                                    style: AppTextStyles.buttontext(context),
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: 20,
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 40,
                  )
                ],
              ),
            ),
          )),
    );
  }

  InkWell builderlistitem(Size size, String image, String title,
      VoidCallback function, BuildContext context) {
    return InkWell(
      onTap: function,
      child: Container(
        height: 52,
        width: size.width,
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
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
                    color: maincolor,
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
            Row(
              children: [
                Icon(
                  Icons.arrow_forward_ios,
                  color: maincolor,
                  size: 20,
                ),
                SizedBox(
                  width: 20,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  GestureDetector _plansPart(Size size, String link, String text, bool value,
      BuildContext context, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: size.width * 0.25,
        width: size.width * 0.23,
        decoration: BoxDecoration(
          color: value ? const Color(0xffFEECAB) : null,
          borderRadius: value ? BorderRadius.circular(15) : null,
          border: value ? Border.all(color: maincolor) : null,
        ),
        child: Column(
          children: [
            Expanded(
                flex: 5,
                child: SizedBox(
                  child: Center(
                    child: Lottie.asset(link),
                  ),
                )),
            Expanded(
                flex: 3,
                child: Center(
                  child: RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                          style: AppTextStyles.fontinMychit_4(context),
                          children: [TextSpan(text: text)])),
                )),
          ],
        ),
      ),
    );
  }

  AppBar buildAppBar(BuildContext context, PageRouter page) {
    return AppBar(
      backgroundColor: Colors.white,
      title: Text('Home', style: AppTextStyles.appBartitile(context)),
      iconTheme: IconThemeData(color: maincolor),
      actions: [
        const SizedBox(width: 5),
        GestureDetector(
          onTap: () => page.notification(context),
          child: SizedBox(
            height: 30,
            width: 30,
            child: Image.asset('assets/image/notification.png'),
          ),
        ),
        const SizedBox(width: 10),
      ],
    );
  }

  Future<void> _showlogout(BuildContext context, AIPCalling api) {
    return showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: Container(
            padding: const EdgeInsets.all(16.0),
            height: 200,
            width: 350,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Are you sure, do you want to logout?',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.mychit_1(context),
                ),
                const SizedBox(height: 50),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    InkWell(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        height: 50,
                        width: 150,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: maincolor,
                        ),
                        child: Center(
                          child: Text(
                            'No',
                            style: AppTextStyles.login_1(context),
                          ),
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () => api.logout(context),
                      child: Container(
                        height: 50,
                        width: 150,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: maincolor,
                              width: 1,
                            )),
                        child: Center(
                          child: Text(
                            'Yes',
                            style: AppTextStyles.kycpage_1(context),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _showreferrals(BuildContext context) {
    return showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: Container(
            padding: const EdgeInsets.all(16.0),
            height: 200,
            width: 350,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Invite Your Friends.',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.referral_2(context),
                ),
                SizedBox(
                  height: 10,
                ),
                Text(
                  '"Refer Friends, Get Rewards!"',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.referral_1(context),
                ),
                SizedBox(
                  height: 40,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Container(
                      height: 40,
                      width: 200,
                      decoration: BoxDecoration(
                          color: Colors.white30,
                          borderRadius: BorderRadius.circular(10)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Text(
                            'UVKLiemsksILU',
                            style: AppTextStyles.referral_3(context),
                          ),
                          Icon(
                            Icons.copy,
                            color: Colors.black,
                            size: 18,
                          )
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 40,
                      width: 40,
                      child: Center(
                        child: Image.asset('assets/image/whatsappimage.png'),
                      ),
                    ),
                    SizedBox(
                      height: 40,
                      width: 40,
                      child: Center(
                        child: Icon(Icons.share),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }
}

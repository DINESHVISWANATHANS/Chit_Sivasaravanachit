import 'package:flutter/material.dart';
import 'package:sivasaravanachit/home/respository/api_functions.dart';
import 'package:sivasaravanachit/utils/constants.dart';
import 'package:sivasaravanachit/utils/router_function.dart';

class LiveAuctionList extends StatelessWidget {
  const LiveAuctionList({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    PageRouter page = PageRouter();
    AIPCalling api = AIPCalling();
    return Scaffold(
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
                () => page.profile(context), context),
            builderlistitem(size, 'assets/image/chit_1.png', 'My Chit',
                () => page.profile(context), context),
            builderlistitem(size, 'assets/image/live_action_2.png',
                'Live Auction', () => page.profile(context), context),
            builderlistitem(size, 'assets/image/history_1.png', 'History',
                () => page.profile(context), context),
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
                size, 'assets/image/solar_settings-broken.png', 'Settings', () {
              page.settingsPage(context);
            }, context),
            builderlistitem(
                size, 'assets/image/iconoir_notes.png', 'Terms & Condiction',
                () {
              page.termsandconditions(context);
            }, context),
            builderlistitem(size, 'assets/image/Frame_1.png', 'Referrals', () {
              _showreferrals(context);
            }, context),
            builderlistitem(
                size, 'assets/image/hugeicons_logout-02.png', 'Logout', () {
              _showlogout(context, api);
            }, context),
          ],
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
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 15,
              ),
              Text(
                'Upcoming Auctions',
                style: AppTextStyles.mychit_1(context),
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                '19/12/2024',
                style: AppTextStyles.fontinMychit_1(context),
              ),
              SizedBox(
                height: 10,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: size.height * 0.18,
                    width: size.width * 0.85,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: maincolor,
                        width: 1,
                      ),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Live Auction Room Starts at',
                            style: AppTextStyles.live_chit_1(context),
                          ),
                          SizedBox(
                            height: 5,
                          ),
                          Text(
                            '02:30 PM',
                            style: AppTextStyles.history(context),
                          ),
                          SizedBox(
                            height: 20,
                          ),
                          Text(
                            'January Month Chit',
                            style: AppTextStyles.live_chit_1(context),
                          ),
                          SizedBox(
                            height: 5,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '₹ 10,00,000',
                                style: AppTextStyles.history(context),
                              ),
                              GestureDetector(
                                onTap: () => page.liveauction(context),
                                child: Container(
                                  height: 30,
                                  width: 100,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    color: primarycolor,
                                  ),
                                  child: Center(
                                    child: Text(
                                      'Join',
                                      style:
                                          AppTextStyles.fontinMychit_1(context),
                                    ),
                                  ),
                                ),
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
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

  AppBar buildAppBar(BuildContext context, PageRouter page) {
    return AppBar(
      backgroundColor: Colors.white,
      iconTheme: IconThemeData(color: maincolor),
      title: Text('Live Auction', style: AppTextStyles.appBartitile(context)),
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

  InkWell builderlistitem(Size size, String image, String title,
      VoidCallback function, BuildContext context) {
    return InkWell(
      onTap: function,
      child: Column(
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
        ],
      ),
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
}

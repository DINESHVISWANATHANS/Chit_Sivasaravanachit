import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:sivasaravanachit/home/model/chithistory.dart';
import 'package:sivasaravanachit/home/model/paymenthistory.dart';
import 'package:sivasaravanachit/home/respository/api_functions.dart';
import 'package:sivasaravanachit/utils/constants.dart';
import 'package:sivasaravanachit/utils/router_function.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  bool chithistory = true;
  PageRouter page = PageRouter();
  AIPCalling api = AIPCalling();

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: buildAppBar(),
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
                () => page.profile(context)),
            builderlistitem(size, 'assets/image/chit_1.png', 'My Chit',
                () => page.profile(context)),
            builderlistitem(size, 'assets/image/live_action_2.png',
                'Live Auction', () => page.profile(context)),
            builderlistitem(size, 'assets/image/history_1.png', 'History',
                () => page.profile(context)),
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
                'Profile', () => page.profile(context)),
            builderlistitem(size, 'assets/image/uiw_verification.png',
                'Verfication', () => page.verification(context)),
            builderlistitem(
                size, 'assets/image/solar_settings-broken.png', 'Settings', () {
              page.settingsPage(context);
            }),
            builderlistitem(
                size, 'assets/image/iconoir_notes.png', 'Terms & Condiction',
                () {
              page.termsandconditions(context);
            }),
            builderlistitem(size, 'assets/image/Frame_1.png', 'Referrals', () {
              _showreferrals(context);
            }),
            builderlistitem(
                size, 'assets/image/hugeicons_logout-02.png', 'Logout', () {
              _showlogout(context, api);
            }),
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
              const Color(0xffFFF6DA),
              Colors.white,
            ],
          ),
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: size.height * 0.05,
                  width: size.width * 0.9,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.black),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            chithistory = true;
                          });
                        },
                        child: Container(
                          width: size.width * 0.446,
                          decoration: BoxDecoration(
                            color: chithistory ? maincolor : Colors.white,
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(15),
                              bottomLeft: Radius.circular(15),
                            ),
                          ),
                          child: Center(
                            child: Text(
                              'Chit History',
                              style: chithistory
                                  ? AppTextStyles.history_1(context)
                                  : AppTextStyles.history(context),
                            ),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            chithistory = false;
                          });
                        },
                        child: Container(
                          width: size.width * 0.446,
                          decoration: BoxDecoration(
                            color: chithistory ? Colors.white : maincolor,
                            borderRadius: const BorderRadius.only(
                              topRight: Radius.circular(15),
                              bottomRight: Radius.circular(15),
                            ),
                          ),
                          child: Center(
                            child: Text(
                              'Payment History',
                              style: chithistory
                                  ? AppTextStyles.history(context)
                                  : AppTextStyles.history_1(context),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Expanded(
              child: chithistory
                  ? FutureBuilder(
                      future: api.chithistory(),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return Center(
                            child: CircularProgressIndicator(color: maincolor),
                          );
                        } else if (snapshot.hasError) {
                          return Center(
                            child: Text('Error: ${snapshot.error}'),
                          );
                        } else if (!snapshot.hasData || snapshot.data == null) {
                          return const Center(
                            child: Text('No data available'),
                          );
                        } else {
                          final data = snapshot.data;
                          List<MonthlyList> monthlyList =
                              data?.monthlyList ?? [];
                          if (monthlyList.isEmpty) {
                            return const Center(
                              child: Text('No chits available'),
                            );
                          }
                          return ListView.builder(
                            itemCount: monthlyList.length,
                            itemBuilder: (context, index) {
                              final item = monthlyList[index];
                              return buildChitHistory(
                                size,
                                item.chitName ?? 'Unknown Chit',
                                item.chitValue ?? 'Unknown Value',
                                item.noIns ?? 'Unknown No Ins',
                                item.paidDue ?? 'Unknown Paid Due',
                                item.status ?? 'Completed',
                                item.actionDate ?? 'Unknown Date',
                              );
                            },
                          );
                        }
                      },
                    )
                  : FutureBuilder(
                      future: api.Paymenthistory(),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return Center(
                            child: CircularProgressIndicator(color: maincolor),
                          );
                        } else if (snapshot.hasError) {
                          return Center(
                            child: Text('Error: ${snapshot.error}'),
                          );
                        } else if (!snapshot.hasData || snapshot.data == null) {
                          return const Center(
                            child: Text('No data available'),
                          );
                        }
                        final data = snapshot.data;
                        List<Receipts> receiptsList = data?.receipts ?? [];
                        if (receiptsList.isEmpty) {
                          return const Center(
                            child: Text('No payment history available'),
                          );
                        }
                        return ListView.builder(
                          itemCount: receiptsList.length,
                          itemBuilder: (context, index) {
                            final item = receiptsList[index];
                            return buildPaymentHistory(
                              size,
                              item.gname ?? 'Unknown Name',
                              item.amount ?? 'Unknown Amount',
                              item.data ?? 'Unknown Date',
                              '***',
                              true,
                            );
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildPaymentHistory(Size size, String chitname, String transID,
      String date, String time, bool payment) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: Container(
        height: size.height * 0.13,
        width: size.width * 0.9,
        child: Row(
          children: [
            SizedBox(
              height: size.height * 0.08,
              width: size.width * 0.2,
              child: Center(
                child: Lottie.asset('assets/lottie/Animation_8.json'),
              ),
            ),
            SizedBox(
              height: size.height * 0.08,
              width: size.width * 0.5,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    chitname,
                    style: AppTextStyles.profiletext(context),
                  ),
                  Text(
                    'Amount Paid : ${transID}',
                    style: AppTextStyles.history_2(context),
                  ),
                  Text(
                    date,
                    style: AppTextStyles.history_2(context),
                  )
                ],
              ),
            ),
            SizedBox(
                height: size.height * 0.08,
                width: size.width * 0.2,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(
                      time,
                      style: AppTextStyles.history_3(context),
                    ),
                    Container(
                      height: 25,
                      width: 55,
                      decoration: BoxDecoration(
                        color:
                            payment ? Color(0xffFFE59D) : Color(0xffB6E4C096),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Center(
                        child: Text(
                          payment ? 'Paid' : 'Failed',
                          style: payment
                              ? AppTextStyles.history(context)
                              : AppTextStyles.history_4(context),
                        ),
                      ),
                    )
                  ],
                )),
          ],
        ),
      ),
    );
  }

  Widget buildChitHistory(
    Size size,
    String chitname,
    String chitvalue,
    String paid,
    String totalinst,
    String status,
    String data,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: SizedBox(
        height: size.height * 0.25,
        width: size.width * 0.85,
        child: Column(
          children: [
            Container(
              height: 50,
              width: size.width * 0.85,
              decoration: const BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(25),
                  topRight: Radius.circular(25),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      chitname,
                      style: AppTextStyles.buttontext(context),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              height: size.height * 0.19,
              width: size.width * 0.85,
              decoration: BoxDecoration(
                  image: DecorationImage(
                      fit: BoxFit.fill,
                      image: AssetImage(
                        'assets/image/line_box.png',
                      ))),
              child: Column(
                children: [
                  SizedBox(
                    height: 10,
                  ),
                  chit_title('Chit value', 'Paid'),
                  SizedBox(
                    height: 5,
                  ),
                  chit_data(
                    chitvalue,
                    '${paid}/${totalinst}',
                    iconWidget: Icon(
                      Icons.currency_rupee_rounded,
                      color: maincolor,
                      size: 14,
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  chit_title('Total Inst', 'status'),
                  SizedBox(
                    height: 5,
                  ),
                  chit_data(
                    totalinst,
                    status,
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  chit_title('Auction Details', ''),
                  SizedBox(
                    height: 5,
                  ),
                  chit_data(
                    data,
                    '',
                  ),
                  SizedBox(
                    height: 15,
                  ),
                ],
              ),
            ),
          ],
        ),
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

  Padding chit_data(String val_1, String val_2,
      {Widget? iconWidget, Widget? iconWidget_1}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              if (iconWidget != null)
                iconWidget, // Display the icon if it's not null
              Text(
                val_1,
                style: AppTextStyles.mychit_2(context),
              ),
            ],
          ),
          SizedBox(
            width: 80,
            child: Row(
              children: [
                if (iconWidget_1 != null) iconWidget_1,
                Text(
                  val_2,
                  style: AppTextStyles.mychit_2(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Padding chit_title(String title_1, String title_2) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title_1,
            style: AppTextStyles.login_2(context),
          ),
          SizedBox(
            width: 80,
            child: Text(
              title_2,
              style: AppTextStyles.login_2(context),
            ),
          ),
        ],
      ),
    );
  }

  AppBar buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      iconTheme: IconThemeData(color: maincolor),
      title: Text('History', style: AppTextStyles.appBartitile(context)),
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

  InkWell builderlistitem(
      Size size, String image, String title, VoidCallback function) {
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

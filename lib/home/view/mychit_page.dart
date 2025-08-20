import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:lottie/lottie.dart';
import 'package:sivasaravanachit/components/bottomSheet_1.dart';
import 'package:sivasaravanachit/home/model/mychits.dart';
import 'package:sivasaravanachit/home/respository/api_functions.dart';
import 'package:sivasaravanachit/utils/constants.dart';
import 'package:sivasaravanachit/utils/router_function.dart';

class MychitPage extends StatefulWidget {
  const MychitPage({super.key});

  @override
  State<MychitPage> createState() => _MychitPageState();
}

class _MychitPageState extends State<MychitPage> {
  bool expanded = false;
  PageRouter page = PageRouter();
  AIPCalling api = AIPCalling();
  double totalAmount = 0.0; // Track total amount outside of the FutureBuilder
  List<bool> selectionStates = []; // Track checkbox states
  bool isApiCalled = false;
  int selectedchit = 0;
  double amounttotal = 0;
  final controller = Get.put(Paymentmethod());
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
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
      body: Obx(
        () => Container(
          height: size.height,
          width: size.width,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.bottomRight,
              end: Alignment.topLeft,
              colors: [Color(0xffFFF6DA), Colors.white],
            ),
          ),
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: buildBody(size, context),
            ),
          ),
        ),
      ),
    );
  }

  AppBar buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      iconTheme: IconThemeData(color: maincolor),
      title: Text('My Chits', style: AppTextStyles.appBartitile(context)),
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

  Widget buildBody(Size size, BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text('(${controller.selectedchit} Chit selected)',
                style: AppTextStyles.fontinMychit_1(context)),
            const SizedBox(width: 5),
            SizedBox(
              height: 40,
              width: 40,
              child: Lottie.asset('assets/lottie/Animation_7.json'),
            ),
          ],
        ),
        Row(
          children: [
            Text('Total Chits Amount :',
                style: AppTextStyles.fontinMychit_2(context)),
            Icon(Icons.currency_rupee_rounded, color: maincolor, size: 20),
            Text(controller.totalamount.string,
                style: AppTextStyles.fontinMychit_3(context)),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                if (controller.totalamount.value > 0) {
                  payamount(context, controller.totalamount.value.toDouble(), 0,
                      145, 'TCM');
                }
              },
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 45),
                backgroundColor: primarycolor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              child: Text('Pay', style: AppTextStyles.fontinMychit_5(context)),
            ),
          ],
        ),
        const SizedBox(height: 10),
        buildOverviewSection(size),
        const SizedBox(height: 10),
        expanded
            ? FutureBuilder(
                future: api.Chitoverview(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return SizedBox(
                      height: size.height * 0.6,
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
                  } else if (!snapshot.hasData || snapshot.data == null) {
                    return Center(
                      child: Text('No data available'),
                    );
                  } else {
                    final data = snapshot.data;
                    return profileoverview(
                        size,
                        data!.name.toString(),
                        data!.totalChValue.toString(),
                        data!.upChValue.toString(),
                        data!.pChValue.toString(),
                        data!.interest.toString(),
                        data!.principal.toString(),
                        data!.tolDueAmt.toString());
                  }
                },
              )
            : Container(),
        FutureBuilder(
          future: api.mychits(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return SizedBox(
                height: size.height * 0.6,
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
            } else if (!snapshot.hasData || snapshot.data == null) {
              return Center(
                child: Text('No data available'),
              );
            } else {
              final data = snapshot.data;
              List<MonthlyList> monthlyList = data?.monthlyList ?? [];

              if (monthlyList.isEmpty) {
                return Center(
                  child: Text('No chits available'),
                );
              }

              // Initialize selectionStates if not already initialized
              if (selectionStates.isEmpty) {
                selectionStates = List.filled(monthlyList.length, false);
              }

              return SizedBox(
                height: size.height * 0.66,
                child: ListView.builder(
                  itemCount: monthlyList.length,
                  itemBuilder: (context, index) {
                    final item = monthlyList[index];
                    return buildChitDetails(
                      size,
                      item.chitName.toString(),
                      item.chitValue.toString(),
                      item.paidDue.toString(),
                      item.noIns.toString(),
                      'NPS',
                      item.actionDate.toString(),
                      item.currentBalance.toString(),
                      item.insAmount.toString(),
                      selectionStates[
                          index], // Pass the current selection state
                      (bool? newValue) {
                        setState(() {
                          selectionStates[index] = newValue ?? false;

                          if (selectionStates[index]) {
                            // Add the amount to total if checked
                            totalAmount +=
                                double.tryParse(item.insAmount.toString()) ??
                                    0.0;
                            controller.selectedchit.value++;
                          } else {
                            // Subtract the amount from total if unchecked
                            totalAmount -=
                                double.tryParse(item.insAmount.toString()) ??
                                    0.0;
                            controller.selectedchit.value--;
                          }

                          // Update the controller with the new total amount
                          controller.totalamount.value = totalAmount.toInt();
                          print("Total amount: $totalAmount");
                        });
                      },
                    );
                  },
                ),
              );
            }
          },
        ),
      ],
    );
  }

  Column profileoverview(
      Size size,
      String name,
      String total_Chit_Value,
      String unPriced_Chit_Value,
      String priced_Chit_Value,
      String interest,
      String Outstanding,
      String Total_Chit_Due_Amount) {
    return Column(
      children: [
        Container(
          height: 200,
          width: 200,
          decoration: BoxDecoration(
              image: DecorationImage(
                  image: AssetImage('assets/image/profile_bg.png'))),
          child: Center(
            child: Container(
              height: 180,
              width: 180,
              decoration: BoxDecoration(
                  image: DecorationImage(
                      image: AssetImage('assets/image/profile_img.png'))),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              Text(
                'Name    :',
                style: AppTextStyles.mychit_3(context),
              ),
              Text(
                name,
                style: AppTextStyles.kycpage_1(context),
              )
            ],
          ),
        ),
        SizedBox(
          height: 10,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              Text(
                'User ID :',
                style: AppTextStyles.mychit_3(context),
              ),
              Text(
                'SSC123',
                style: AppTextStyles.kycpage_1(context),
              )
            ],
          ),
        ),
        SizedBox(
          height: 10,
        ),
        SizedBox(
          height: size.height * 0.39,
          width: size.width * 0.85,
          child: Column(
            children: [
              Container(
                height: 50,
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
                        'Chit Overview',
                        style: AppTextStyles.mychit_4(context),
                      )
                    ],
                  ),
                ),
              ),
              Container(
                height: size.height * 0.33,
                width: size.width * 0.85,
                decoration: BoxDecoration(
                    image: DecorationImage(
                        fit: BoxFit.fill,
                        image: AssetImage(
                          'assets/image/prof_img_bg.png',
                        ))),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      SizedBox(
                        height: 10,
                      ),
                      Row(
                        children: [
                          Text(
                            'Total Chit Value',
                            style: AppTextStyles.login_2(context),
                          )
                        ],
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.currency_rupee_rounded,
                                size: 18,
                                color: maincolor,
                              ),
                              Text(
                                total_Chit_Value,
                                style: AppTextStyles.mychit_2(context),
                              )
                            ],
                          ),
                          Text(
                            'UnPriced Chit Value',
                            style: AppTextStyles.login_2(context),
                          )
                        ],
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Priced Chit Value',
                            style: AppTextStyles.login_2(context),
                          ),
                          Row(
                            children: [
                              Icon(
                                Icons.currency_rupee_rounded,
                                size: 18,
                                color: maincolor,
                              ),
                              Text(
                                unPriced_Chit_Value,
                                style: AppTextStyles.mychit_2(context),
                              )
                            ],
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Row(
                        children: [
                          Icon(
                            Icons.currency_rupee_rounded,
                            size: 18,
                            color: maincolor,
                          ),
                          Text(
                            priced_Chit_Value,
                            style: AppTextStyles.mychit_2(context),
                          )
                        ],
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      Row(
                        children: [
                          Text(
                            'LOANS :',
                            style: AppTextStyles.mychit_5(context),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Interest',
                            style: AppTextStyles.login_2(context),
                          ),
                          Text(
                            'Outstanding Principle ',
                            style: AppTextStyles.login_2(context),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.currency_rupee_rounded,
                                size: 18,
                                color: maincolor,
                              ),
                              Text(
                                interest,
                                style: AppTextStyles.mychit_2(context),
                              )
                            ],
                          ),
                          Row(
                            children: [
                              Icon(
                                Icons.currency_rupee_rounded,
                                size: 18,
                                color: maincolor,
                              ),
                              Text(
                                Outstanding,
                                style: AppTextStyles.mychit_2(context),
                              )
                            ],
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            'Total Chit Due Amount',
                            style: AppTextStyles.login_2(context),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.currency_rupee_rounded,
                                size: 18,
                                color: maincolor,
                              ),
                              Text(
                                Total_Chit_Due_Amount,
                                style: AppTextStyles.mychit_2(context),
                              )
                            ],
                          ),
                          SizedBox(
                              width: size.width * 0.2,
                              child: Image.asset('assets/image/Arrow 1.png')),
                          ElevatedButton(
                            onPressed: () {
                              payamount(
                                  context,
                                  double.tryParse(Total_Chit_Due_Amount) ?? 0.0,
                                  0,
                                  145,
                                  'TCA');
                            },
                            style: ElevatedButton.styleFrom(
                              padding: EdgeInsets.symmetric(horizontal: 40),
                              backgroundColor: primarycolor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25),
                              ),
                            ),
                            child: Text('Pay',
                                style: AppTextStyles.fontinMychit_4(context)),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 20,
        ),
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

  void payamount(BuildContext context, double amount, int due, double penalty,
      String name) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return DraggableScrollableSheet(
          expand: false,
          maxChildSize: 0.8,
          builder: (BuildContext context, ScrollController scrollController) {
            return Bottomsheet1(
              scrollController: scrollController,
              amount: amount,
              due: due,
              name: name,
              penalty: penalty,
            );
          },
        );
      },
    );
  }

  Widget buildOverviewSection(Size size) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GestureDetector(
        onTap: () {
          setState(() {
            expanded = !expanded;
          });
        },
        child: Container(
          height: 50,
          width: size.width,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            gradient: LinearGradient(
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
              colors: [Colors.white, Color.fromARGB(255, 252, 241, 210)],
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text('Current Chit Overview',
                  style: AppTextStyles.mychit_1(context)),
              Icon(Icons.keyboard_arrow_down_rounded, color: maincolor),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildChitDetails(
    Size size,
    String chitname,
    String amount,
    String paid,
    String totalinst,
    String status,
    String data,
    String currentbal,
    String insamount,
    bool selectedval,
    Function(bool?) onChanged,
  ) {
    return SizedBox(
      height: size.height * 0.32,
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
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Checkbox(
                        value: selectedval,
                        checkColor: Colors.white,
                        side: BorderSide(
                          color: Colors.white,
                          width: 1.5,
                        ),
                        onChanged: onChanged,
                      ),
                      Text(
                        chitname,
                        style: AppTextStyles.buttontext(context),
                      ),
                      SizedBox(
                        width: 10,
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 20,
                    width: 20,
                  )
                ],
              ),
            ),
          ),
          Container(
            height: size.height * 0.25,
            width: size.width * 0.85,
            decoration: BoxDecoration(
                image: DecorationImage(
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
                  amount,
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
                chit_title('Auction Details', 'Current Bal'),
                SizedBox(
                  height: 5,
                ),
                chit_data(
                  data,
                  currentbal,
                  iconWidget_1: Icon(
                    Icons.currency_rupee_rounded,
                    color: maincolor,
                    size: 14,
                  ),
                ),
                SizedBox(
                  height: 15,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.currency_rupee_rounded,
                            size: 20,
                          ),
                          Text(
                            insamount,
                            style: AppTextStyles.login_4(context),
                          ),
                        ],
                      ),
                      ElevatedButton(
                        onPressed: () {
                          payamount(context, double.tryParse(insamount) ?? 0.0,
                              int.tryParse(paid) ?? 0, 145, chitname);
                        },
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(horizontal: 40),
                          backgroundColor: primarycolor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                        ),
                        child: Text('Pay',
                            style: AppTextStyles.fontinMychit_4(context)),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ],
      ),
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

class Paymentmethod extends GetxController {
  final Rx<int> selectedchit = 0.obs;
  final Rx<int> totalamount = 0.obs;
}

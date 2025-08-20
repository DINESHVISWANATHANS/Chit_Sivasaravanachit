import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:sivasaravanachit/home/model/notificationpayment.dart';
import 'package:sivasaravanachit/home/model/officalnotification.dart';
import 'package:sivasaravanachit/home/respository/api_functions.dart';
import 'package:sivasaravanachit/utils/constants.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  bool chitnotification = true;
  AIPCalling api = AIPCalling();

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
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
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: size.height * 0.05,
                  width: size.width * 0.9,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.black)),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            chitnotification = !chitnotification;
                          });
                        },
                        child: Container(
                          width: size.width * 0.45,
                          decoration: BoxDecoration(
                              color:
                                  chitnotification ? maincolor : Colors.white,
                              borderRadius: BorderRadius.circular(15)),
                          child: Center(
                            child: Text(
                              'Official notification',
                              style: chitnotification ? AppTextStyles.history_1(context) : AppTextStyles.history(context),
                            ),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            chitnotification = !chitnotification;
                          });
                        },
                        child: Container(
                          width: size.width * 0.445,
                          decoration: BoxDecoration(
                              color:
                                  chitnotification ? Colors.white : maincolor,
                              borderRadius: BorderRadius.circular(15)),
                          child: Center(
                            child: Text(
                              'Payment Notification',
                              style: chitnotification ? AppTextStyles.history(context) : AppTextStyles.history_1(context),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),
            chitnotification
                ? FutureBuilder(
                    future: api.Officalnotification(),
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
                        List<ChitNotification> monthlyList =
                            data?.chitNotification ?? [];
                        return SingleChildScrollView(
                          child: SizedBox(
                            height: size.height * 0.76,
                            child: ListView.builder(
                              itemCount: monthlyList.length,
                              itemBuilder: (context, index) {
                                final item = monthlyList[index];
                                return BuildofficialNotification(
                                  size,
                                  10,
                                  item.chitName.toString(),
                                  item.chitValue.toString(),
                                  item.message.toString(),
                                );
                              },
                            ),
                          ),
                        );
                      }
                    })
                : FutureBuilder(
                    future: api.notificationpay(),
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
                        List<Payment> monthlyList = data?.payment ?? [];
                        return SingleChildScrollView(
                          child: SizedBox(
                            height: size.height * 0.76,
                            child: ListView.builder(
                              itemCount: monthlyList.length,
                              itemBuilder: (context, index) {
                                final item = monthlyList[index];
                                print(item.status);
                                return BuildofficialNotification(
                                  size,
                                  2,
                                  'Payment ${item.status}',
                                  item.chitValue.toString(),
                                  item.message.toString(),
                                );
                              },
                            ),
                          ),
                        );
                      }
                    }),
          ],
        ),
      ),
    );
  }

  Widget BuildofficialNotification(
      Size size, int val, String name, String time, String message) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: SizedBox(
        height: size.height * 0.12,
        width: size.width * 0.8,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                if (val == 10)
                  SizedBox(
                    height: size.height * 0.1,
                    width: size.width * 0.2,
                    child: Lottie.asset('assets/lottie/Animation_9.json'),
                  ),
                if (val == 1)
                  SizedBox(
                    height: size.height * 0.1,
                    width: size.width * 0.2,
                    child: Lottie.asset(
                        'assets/lottie/Animation_Payment Alert.json'),
                  ),
                if (val == 2)
                  SizedBox(
                    height: size.height * 0.1,
                    width: size.width * 0.2,
                    child: Lottie.asset(
                        'assets/lottie/Animation_Payment successfully.json'),
                  ),
                if (val == 3)
                  SizedBox(
                    height: size.height * 0.1,
                    width: size.width * 0.2,
                    child: Lottie.asset(
                        'assets/lottie/Animation _Payment Failed.json'),
                  ),
                SizedBox(
                  height: size.height * 0.08,
                  width: size.width * 0.6,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            name,
                            style: AppTextStyles.profiletext(context),
                          ),
                          Text(
                            time,
                            style: AppTextStyles.history_3(context),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 10, left: 5),
                        child: Text(
                          message,
                          style: AppTextStyles.history_2(context),
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
            Container(
              height: 1,
              width: size.width * 0.7,
              color: maincolor,
            )
          ],
        ),
      ),
    );
  }

  AppBar buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      leading: GestureDetector(
        onTap: () {
          Navigator.of(context).pop();
        },
        child: Icon(
          Icons.arrow_back_ios_new,
          color: maincolor,
        ),
      ),
      title: Text('Notification', style: AppTextStyles.appBartitile(context)),
    );
  }
}

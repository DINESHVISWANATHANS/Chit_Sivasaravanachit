import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:sivasaravanachit/utils/constants.dart';

class LiveAuction extends StatefulWidget {
  const LiveAuction({super.key});

  @override
  State<LiveAuction> createState() => _LiveAuctionState();
}

class _LiveAuctionState extends State<LiveAuction> {
  bool isExpanded = true;
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: buildAppBar(),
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
            children: [
              SizedBox(
                height: 10,
              ),
              SizedBox(
                height: 70,
                width: size.width,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                          height: 60,
                          child:
                              Lottie.asset('assets/lottie/Animation_10.json')),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                              height: 60,
                              child: Lottie.asset(
                                  'assets/lottie/Animation_11.json')),
                          Text(
                            '1:36',
                            style: AppTextStyles.live_chit_1(context),
                          ),
                          Text(
                            'Min',
                            textAlign: TextAlign.end,
                            style: AppTextStyles.live_chit_2(context),
                          )
                        ],
                      ),
                      SizedBox(
                        width: 100,
                      )
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Container(
                width: size.width * 0.9,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(width: 1, color: maincolor)),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            'January Month Chit',
                            style: AppTextStyles.live_chit_1(context),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            '₹ 10,00,000',
                            style: AppTextStyles.referral_2(context),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          SizedBox(
                              height: size.height * 0.3,
                              child: ListView(
                                children: [
                                  auction_member(size, 'SSC 621', '₹ 1,60,000'),
                                  auction_member(size, 'SSC 621', '₹ 1,60,000'),
                                  auction_member(size, 'SSC 621', '₹ 1,60,000'),
                                  auction_member(size, 'SSC 621', '₹ 1,60,000'),
                                  auction_member(size, 'SSC 621', '₹ 1,60,000'),
                                  auction_member(size, 'SSC 621', '₹ 1,60,000'),
                                ],
                              )),
                        ],
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      isExpanded
                          ? Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Ongoing Bidding Value',
                                  style: AppTextStyles.live_chit_3(context),
                                ),
                                SizedBox(
                                  height: 20,
                                ),
                                Container(
                                  height: 50,
                                  width: 150,
                                  decoration: BoxDecoration(
                                    color: maincolor,
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: Center(
                                    child: Text(
                                      '₹ 5,00,000',
                                      style: AppTextStyles.login_1(context),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Text(
                                  'Enter Your Bid',
                                  style: AppTextStyles.live_chit_1(context),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                SizedBox(
                                  height: 50,
                                  width: size.width * 0.8,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      SizedBox(
                                        height: 50,
                                        width: size.width * 0.4,
                                        child: TextFormField(
                                          decoration: InputDecoration(
                                            hintText: '₹ 5,00,000',
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(15),
                                            ),
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(15.0),
                                              borderSide: BorderSide(
                                                color: maincolor,
                                                width: 1.0,
                                              ),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(15.0),
                                              borderSide: BorderSide(
                                                color: maincolor,
                                                width: 1.0,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Container(
                                        height: 50,
                                        width: size.width * 0.35,
                                        decoration: BoxDecoration(
                                          color: maincolor,
                                          borderRadius:
                                              BorderRadius.circular(15),
                                        ),
                                        child: Center(
                                          child: Text(
                                            'Bid',
                                            style: AppTextStyles.buttontext(context),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  height: 20,
                                ),
                                Center(
                                  child: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        isExpanded = false;
                                      });
                                    },
                                    child: Container(
                                      height: 50,
                                      width: size.width * 0.7,
                                      decoration: BoxDecoration(
                                        color: maincolor,
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      child: Center(
                                        child: Text(
                                          'CALL OFF',
                                          style: AppTextStyles.login_1(context),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                              ],
                            )
                          : Container(),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Padding auction_member(Size size, String tokenid, String bidval) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              SizedBox(
                height: 40,
                width: 40,
                child: Center(
                  child: Image.asset('assets/image/live_auction.png'),
                ),
              ),
              Column(
                children: [
                  Text(
                    'Token No',
                    style: AppTextStyles.chit_2(context),
                  ),
                  Text(
                    tokenid,
                    style: AppTextStyles.mychit_2(context),
                  ),
                ],
              ),
              Column(
                children: [
                  Text(
                    'Bid value',
                    style: AppTextStyles.chit_2(context),
                  ),
                  Text(
                    bidval,
                    style: AppTextStyles.mychit_2(context),
                  ),
                ],
              )
            ],
          ),
          SizedBox(
            height: 10,
          ),
          Container(
            height: 0.5,
            width: size.width * 0.65,
            color: Colors.black,
          )
        ],
      ),
    );
  }

  AppBar buildAppBar() {
    return AppBar(
      iconTheme: IconThemeData(color: maincolor),
      leading: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Icon(Icons.arrow_back_ios_new,
        ),
      ),
      backgroundColor: Colors.white,
      title: Text('Live Auction', style: AppTextStyles.appBartitile(context)),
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

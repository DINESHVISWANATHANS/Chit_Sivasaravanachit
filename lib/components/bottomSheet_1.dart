// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:sivasaravanachit/utils/constants.dart';

class Bottomsheet1 extends StatefulWidget {
  final ScrollController scrollController;
  final int due;
  final String name;
  final double amount;
  final double penalty;

  const Bottomsheet1({
    Key? key,
    required this.scrollController,
    required this.due,
    required this.name,
    required this.amount,
    required this.penalty,
  }) : super(key: key);

  @override
  State<Bottomsheet1> createState() => _Bottomsheet1State();
}

class _Bottomsheet1State extends State<Bottomsheet1> {
  bool? value = false;
  @override
  Widget build(BuildContext context) {
    double totalamount=widget.amount + widget.penalty;
    String due = widget.due.toString();
    if (due == '0') {
      due = 'Cu';
    } else {
      due = widget.due.toString();
    }
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(25),
          topRight: Radius.circular(25),
        ),
      ),
      child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
          child: SizedBox(
            child: Column(
              children: [
                Container(
                  height: 60,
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
                            Icon(
                              Icons.photo_album_outlined,
                              color: Colors.white,
                              size: 25,
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Text(
                              'Amount Payable',
                              style: AppTextStyles.buttontext(context),
                            ),
                            SizedBox(
                              width: 10,
                            ),
                          ],
                        ),
                        SizedBox()
                      ],
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                      image: DecorationImage(
                          fit: BoxFit.fill,
                          image: AssetImage(
                            'assets/image/prof_img_bg.png',
                          ))),
                  child: Column(
                    children: [
                      SizedBox(
                        height: 15,
                      ),
                      rowbuild(false, '#', "Name", "Subscription"),
                      rowbuild(
                          false, due, widget.name, widget.amount.toString()),
                      SizedBox(
                        height: 15,
                      ),
                      dataforpayment(
                          'Total Subscription', widget.amount.toString()),
                      SizedBox(
                        height: 15,
                      ),
                      dataforpayment('Penalty', widget.penalty.toString()),
                      SizedBox(
                        height: 15,
                      ),
                      dataforpayment('Amount Payable',
                          totalamount.toString()),
                      SizedBox(
                        height: 25,
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                ElevatedButton(
                  onPressed: () {
                    Razorpay razorpay = Razorpay();
                    var options = {
                      'key': 'rzp_live_ILgsfZCZoFIKMb',
                      'amount': totalamount*100,
                      'name': 'Smart Global Solution',
                      'description': 'Pay Chit Amount',
                      'retry': {'enabled': true, 'max_count': 4},
                      'send_sms_hash': true,
                      'prefill': {
                        'contact': '8754716572',
                        'email': 'test@razorpay.com'
                      },
                      'external': {
                        'wallets': ['paytm']
                      }
                    };
                    razorpay.on(Razorpay.EVENT_PAYMENT_ERROR,
                        handlePaymentErrorResponse);
                    razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS,
                        handlePaymentSuccessResponse);
                    razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET,
                        handleExternalWalletSelected);
                    razorpay.open(options);
                  },
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 60),
                    backgroundColor: primarycolor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  child:
                      Text('Pay', style: AppTextStyles.fontinMychit_4(context)),
                ),
              ],
            ),
          )),
    );
  }

  void handlePaymentErrorResponse(PaymentFailureResponse response) {
    /*
    * PaymentFailureResponse contains three values:
    * 1. Error Code
    * 2. Error Description
    * 3. Metadata
    * */
    print(
        "Payment Failed Code: ${response.code}\nDescription: ${response.message}\nMetadata:${response.error.toString()}");
  }

  void handlePaymentSuccessResponse(PaymentSuccessResponse response) {
    /*
    * Payment Success Response contains three values:
    * 1. Order ID
    * 2. Payment ID
    * 3. Signature
    * */
    print("Payment Successful Payment ID: ${response.paymentId}");
  }

  void handleExternalWalletSelected(ExternalWalletResponse response) {
    print("External Wallet Selected ${response.walletName}");
  }

  Padding dataforpayment(String title, String amount) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: AppTextStyles.kycpage_1(context),
          ),
          Text(
            amount,
            style: AppTextStyles.kycpage_1(context),
          ),
        ],
      ),
    );
  }

  Padding rowbuild(bool? val, String date, String month, String amount) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Checkbox(
                value: value,
                checkColor: Colors.white,
                side: BorderSide(
                  color: maincolor,
                  width: 1.5,
                ),
                onChanged: (bool? newValue) {
                  setState(() {
                    value = newValue ?? false;
                  });
                },
              ),
              SizedBox(
                width: 10,
              ),
              Text(
                date,
                style: AppTextStyles.kycpage_1(context),
              ),
              SizedBox(
                width: 10,
              ),
              Text(
                month,
                style: AppTextStyles.kycpage_1(context),
              ),
              SizedBox(
                width: 10,
              ),
              Text(
                amount,
                style: AppTextStyles.kycpage_1(context),
              ),
            ],
          ),
          SizedBox(
            height: 5,
          ),
          Container(
            height: 2,
            width: 230,
            color: maincolor,
          ),
          SizedBox(
            height: 5,
          ),
        ],
      ),
    );
  }
}

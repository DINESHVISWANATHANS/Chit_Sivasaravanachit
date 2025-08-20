import 'dart:async';

import 'package:flutter/material.dart';
import 'package:sivasaravanachit/components/otp_filed.dart';
import 'package:sivasaravanachit/home/respository/api_functions.dart';
import 'package:sivasaravanachit/utils/constants.dart';

class MobileOtp extends StatefulWidget {
  MobileOtp({super.key});

  @override
  State<MobileOtp> createState() => _MobileOtpState();
}

class _MobileOtpState extends State<MobileOtp> {
  final TextEditingController otpController = TextEditingController();

  final TextEditingController mobileNumberController = TextEditingController();

  final AIPCalling api = AIPCalling();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final GlobalKey<FormState> _formKey_1 = GlobalKey<FormState>();
  int _seconds = 30; // Initial countdown time in seconds
  Timer? _timer;

  @override
  void initState() {
    super.initState();
  }

  void startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_seconds > 0) {
        setState(() {
          _seconds--;
        });
      } else {
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel(); // Cancel the timer when the widget is disposed
    super.dispose();
  }

  void resendOtp() {
    if (_seconds == 0) {
      setState(() {
        _seconds = 30; // Reset the timer
      });
      startTimer();
      // Add your resend OTP logic here
      print("OTP resent!");
    }
  }

  String? _validateOtp(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter the OTP';
    }
    if (value.length != 6) {
      return 'OTP must be 6 digits long'; // Adjust to match your API requirements.
    }
    return null;
  }

  String? _validateMobileNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your mobile number';
    }
    if (value.length != 10) {
      return 'Mobile number must be 10 digits long';
    }
    if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
      return 'Please enter a valid mobile number';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;

    return Container(
      height: size.height,
      width: size.width,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomRight,
          end: Alignment.topLeft,
          colors: [
            Color(0xffFFF6DA),
            Colors.white,
          ],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: CustomScrollView(
          slivers: [
            SliverAppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              floating: true, // AppBar will appear when scrolling up
              pinned: true, // Keeps the AppBar visible at the top
              leading: IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Image.asset(
                  'assets/image/lets-icons_back.png',
                  height: 30,
                  width: 30,
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        SizedBox(width: size.width * 0.1),
                        SizedBox(
                          height: size.height * 0.15,
                          width: size.width * 0.5,
                          child: Image.asset(
                            'assets/image/welcome_chit.png',
                            fit: BoxFit.contain,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: size.height * 0.2,
                      width: size.height * 0.2,
                      child: Image.asset('assets/image/chit_img.png'),
                    ),
                    const SizedBox(height: 20),
                    Text('OTP', style: AppTextStyles.login_4(context)),
                    const SizedBox(height: 15),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40),
                      child: Text(
                        'We have sent you a verification code to your phone number',
                        style: AppTextStyles.login_6(context),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 10),
                    inputTextField(
                      context,
                      labelText: 'Enter Mobile Number',
                      controller: mobileNumberController,
                      validator: _validateMobileNumber,
                      suffixIcon: IconButton(
                        icon: Image.asset(
                          'assets/image/otp.png',
                          height: 30,
                          width: 30,
                        ),
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            api.mobilenum(mobileNumberController.text, context);
                            startTimer();
                          }
                        },
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        const SizedBox(width: 40),
                        Text('Enter OTP',
                            style: AppTextStyles.fontinMychit_2(context)),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Form(
                      key: _formKey_1,
                      child: SizedBox(
                        width: size.width * 0.8,
                        child: OtpInputField(
                          otpController: otpController,
                          otpLength: 6,
                          validator: _validateOtp,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Text(
                          _seconds > 0
                              ? 'Resend OTP in $_seconds seconds'
                              : 'You can resend OTP now',
                        ),
                        GestureDetector(
                          onTap: () {
                            if (_formKey.currentState!.validate() &&
                                _seconds == 0) {
                              api.mobilenum(
                                  mobileNumberController.text, context);
                            }
                          },
                          child: Text(
                            'Resend OTP?',
                            style: AppTextStyles.login_5(context),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),
                    InkWell(
                      onTap: () {
                        if (_formKey_1.currentState!.validate()) {
                          api.mobileotp(
                            mobileNumberController.text,
                            otpController.text,
                            context,
                          );
                        }
                      },
                      child: Container(
                        height: 50,
                        width: size.width * 0.7,
                        decoration: BoxDecoration(
                          color: maincolor,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Center(
                          child: Text('VERIFY',
                              style: AppTextStyles.login_1(context)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Padding inputTextField(
    BuildContext context, {
    required String labelText,
    required TextEditingController controller,
    required String? Function(String?) validator,
    Widget? suffixIcon,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: TextFormField(
        controller: controller,
        validator: validator,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
            hintText: labelText,
            hintStyle: AppTextStyles.profileinputtextform(context),
            suffixIcon: suffixIcon,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: maincolor, width: 1),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: maincolor, width: 1),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: const BorderSide(
                  color: Color.fromARGB(220, 42, 166, 69), width: 2),
            ),
            errorStyle: TextStyle(color: maincolor)),
      ),
    );
  }
}

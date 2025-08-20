import 'package:flutter/material.dart';
import 'package:sivasaravanachit/home/respository/api_functions.dart';
import 'package:sivasaravanachit/home/view/login/mobile_otp.dart';
import 'package:sivasaravanachit/utils/constants.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController userid = TextEditingController();
  final TextEditingController password = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool isPasswordObscure = true;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    AIPCalling api = AIPCalling();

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
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          leading: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Image.asset(
                'assets/image/lets-icons_back.png',
                height: 30,
                width: 30,
              )),
        ),
        body: SingleChildScrollView(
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

                // Chit image
                SizedBox(height: size.height * 0.02),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: size.height * 0.2,
                      width: size.height * 0.2,
                      child: Image.asset('assets/image/chit_img.png'),
                    ),
                  ],
                ),

                SizedBox(height: size.height * 0.02),

                // Login text
                Text('Login', style: AppTextStyles.login_4(context)),

                SizedBox(height: 15),

                // User ID input field
                inputTextField(
                  'Enter Chit ID',
                  userid,
                  (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please Enter a Chit ID';
                    }
                    return null;
                  },
                ),

                SizedBox(height: 30),

                // Password input field
                inputTextField(
                  'Enter Password',
                  password,
                  (value) {
                    if (value == null || value.isEmpty) {
                      return 'Password cannot be empty';
                    }
                    return null;
                  },
                  suffixIcon: IconButton(
                    icon: Icon(
                      isPasswordObscure
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: maincolor,
                    ),
                    onPressed: () {
                      setState(() {
                        isPasswordObscure = !isPasswordObscure;
                      });
                    },
                  ),
                  obscureText: isPasswordObscure,
                ),

                SizedBox(height: 15),

                // Forget password link
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.end,
                //   children: [
                //     Text('Forget Password?', style: AppTextStyles.login_5(context)),
                //     SizedBox(width: 30),
                //   ],
                // ),

                SizedBox(height: 30),

                // Login and alternate login options
                Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        if (_formKey.currentState!.validate()) {
                          // If the form is valid, proceed with login
                          api.loginPage(userid.text, password.text, context);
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
                          child: Text('Login', style: AppTextStyles.login_1(context)),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Text('(or) login with', style: AppTextStyles.login_1(context)),
                    SizedBox(height: 10),
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) => MobileOtp()));
                      },
                      child: Container(
                        height: 50,
                        width: size.width * 0.7,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: maincolor),
                        ),
                        child: Center(
                          child: Text('Mobile Number', style: AppTextStyles.login_3(context)),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Custom Input Text Field Widget
  Padding inputTextField(
    String hintText,
    TextEditingController controller,
    String? Function(String?) validator, {
    Widget? suffixIcon,
    bool obscureText = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: TextFormField(
        controller: controller,
        validator: validator,
        obscureText: obscureText,
        decoration: InputDecoration(
            hintText: hintText,
            hintStyle: AppTextStyles.profileinputtextform(context),
            suffixIcon: suffixIcon,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: const BorderSide(color: maincolor, width: 1),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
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

import 'package:flutter/material.dart';
import 'package:sivasaravanachit/home/model/profile.dart';
import 'package:sivasaravanachit/home/respository/api_functions.dart';
import 'package:sivasaravanachit/utils/constants.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  AIPCalling api = AIPCalling();
  TextEditingController name = TextEditingController();
  TextEditingController userID = TextEditingController();
  TextEditingController mobile = TextEditingController();
  TextEditingController mailID = TextEditingController();
  TextEditingController address = TextEditingController();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    api.profileget();
  }

  @override
  Widget build(BuildContext context) {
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
            'Profile',
            style: AppTextStyles.appBartitile(context),
          ),
          actions: [
            SizedBox(width: 10),
          ],
        ),
        body: FutureBuilder<Profile>(
          future: api.profileget(), // Ensure this returns a `Profile` object
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return SizedBox(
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
              final Profile profileData = snapshot.data!;
              final UserDetails? userDetails = profileData.userDetails;

              if (userDetails == null) {
                return Center(
                  child: Text('No user details available'),
                );
              }
              return Buildbody(userDetails);
            }
          },
        ));
  }

  SingleChildScrollView Buildbody(UserDetails userDetails) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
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
          inputtitle('Name :'),
          SizedBox(
            height: 5,
          ),
          inputTextField(userDetails.name.toString(), name, TextInputType.name),
          SizedBox(
            height: 10,
          ),
          inputtitle('User ID :'),
          SizedBox(
            height: 5,
          ),
          inputTextField(
              userDetails.cusid.toString(), userID, TextInputType.emailAddress),
          SizedBox(
            height: 10,
          ),
          inputtitle('Mobile NO :'),
          SizedBox(
            height: 5,
          ),
          inputTextField(
              userDetails.mobile.toString(), mobile, TextInputType.number),
          SizedBox(
            height: 10,
          ),
          inputtitle('Mail ID :'),
          SizedBox(
            height: 5,
          ),
          inputTextField_1(
              userDetails.email.toString(), mailID, TextInputType.name,
              suffixIcon: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Image.asset(
                  'assets/image/ci--note-edit.png',
                  height: 10,
                  width: 10,
                ),
              )),
          SizedBox(
            height: 10,
          ),
          inputtitle('Address :'),
          SizedBox(
            height: 5,
          ),
          multiLineAddressInputField(userDetails.address.toString(), address),
          SizedBox(
            height: 80,
          ),
          GestureDetector(
            onTap: () => api.profilepost(mailID.text, address.text),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 60),
              child: Container(
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: maincolor,
                ),
                child: Center(
                  child: Text(
                    'Request',
                    style: AppTextStyles.profiletext_1(context),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Row inputtitle(String name) {
    return Row(
      children: [
        SizedBox(
          width: 25,
        ),
        Text(
          name,
          style: AppTextStyles.profiletext(context),
        )
      ],
    );
  }

  Padding inputTextField(String data, TextEditingController controller,
      TextInputType textinputtype,
      {Widget? suffixIcon}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: TextFormField(
        controller: controller,
        keyboardType: textinputtype,
        readOnly: true,
        decoration: InputDecoration(
          hintText: data,
          hintStyle: AppTextStyles.profileinputtextform(context),
          suffixIcon: suffixIcon,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25),
            borderSide: BorderSide(
              color: maincolor,
              width: 1,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25),
            borderSide: BorderSide(
              color: maincolor,
              width: 1,
            ),
          ),
        ),
      ),
    );
  }
  Padding inputTextField_1(String data, TextEditingController controller,
      TextInputType textinputtype,
      {Widget? suffixIcon}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: TextFormField(
        controller: controller,
        keyboardType: textinputtype,
        decoration: InputDecoration(
          hintText: data,
          hintStyle: AppTextStyles.profileinputtextform(context),
          suffixIcon: suffixIcon,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25),
            borderSide: BorderSide(
              color: maincolor,
              width: 1,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25),
            borderSide: BorderSide(
              color: maincolor,
              width: 1,
            ),
          ),
        ),
      ),
    );
  }
  Padding multiLineAddressInputField(
      String hintText, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: TextFormField(
        maxLines: 3, // Set the number of lines you want to show
        keyboardType: TextInputType.multiline,
        controller: controller,
        decoration: InputDecoration(
          contentPadding:
              const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
          hintText: hintText,
          suffixIcon: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Image.asset(
              'assets/image/ci--note-edit.png',
              height: 10,
              width: 10,
            ),
          ),
          hintStyle: AppTextStyles.profileinputtextform(context), // Customize the style as needed
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25),
            borderSide: BorderSide(
              color: maincolor, // Ensure mainColor is defined in your theme
              width: 1,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25),
            borderSide: BorderSide(
              color: maincolor,
              width: 1,
            ),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25),
            borderSide: BorderSide(
              color: maincolor,
              width: 1,
            ),
          ),
        ),
      ),
    );
  }
}

import 'dart:io';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sivasaravanachit/utils/constants.dart';

class VerificationPage extends StatefulWidget {
  const VerificationPage({super.key});

  @override
  State<VerificationPage> createState() => _VerificationPageState();
}

class _VerificationPageState extends State<VerificationPage> {
  File? image;
  final picker = ImagePicker();
  Future getImage() async {
    final imagepicked = await picker.pickImage(source: ImageSource.gallery);
    setState(() {
      if (imagepicked != null) {
        image = File(imagepicked.path);
      } else {
        print('No image is picker in Imagepicked');
      }
    });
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
          'Verification',
          style: AppTextStyles.appBartitile(context),
        ),
        actions: [
          SizedBox(width: 10),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'KYC Documents',
                style: AppTextStyles.kycpage(context),
              ),
              SizedBox(
                height: 10,
              ),
              title_bar("Aadhar Card", false),
              SizedBox(
                height: 10,
              ),
              // _image == null ? Text('no image') : Image.file(_image!),
              imagepicker(),
              title_bar("PAN Card", false),
              SizedBox(
                height: 10,
              ),
              // _image == null ? Text('no image') : Image.file(_image!),
              imagepicker(),
              SizedBox(
                height: 10,
              ),
              Text(
                'Other Documents',
                style: AppTextStyles.kycpage(context),
              ),
              SizedBox(
                height: 10,
              ),
              title_bar("Salary Slip", false),
              SizedBox(
                height: 10,
              ),
              // _image == null ? Text('no image') : Image.file(_image!),
              imagepicker(), title_bar("Voter Id", false),
              SizedBox(
                height: 10,
              ),
              // _image == null ? Text('no image') : Image.file(_image!),
              imagepicker(), title_bar("Live Image", false),
              SizedBox(
                height: 10,
              ),
              // _image == null ? Text('no image') : Image.file(_image!),
              imagepicker(),
              SizedBox(
                height: 30,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 60),
                child: Container(
                  height: 50,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: maincolor,
                  ),
                  child: Center(
                    child: Text(
                      'Submit',
                      style: AppTextStyles.profiletext_1(context),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Row imagepicker() {
    return Row(
      children: [
        GestureDetector(
          onTap: getImage,
          child: DottedBorder(
            borderType: BorderType.RRect,
            radius: Radius.circular(50),
            child: SizedBox(
              height: 80,
              width: 80,
              child: Padding(
                padding: const EdgeInsets.all(25.0),
                child: Container(
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      border: Border.all(width: 2, color: Colors.black)),
                  child: Center(
                    child: Icon(Icons.add),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Row title_bar(String name, bool val) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.only(
            bottom: 2,
          ),
          decoration: BoxDecoration(
              border: Border(
                  bottom: BorderSide(
            color: maincolor,
            width: 1.3,
          ))),
          child: Text(
            name,
            style: AppTextStyles.kycpage_1(context),
          ),
        ),
        SizedBox(
          width: 10,
        ),
        val
            ? SizedBox(
                child: Image.asset('assets/image/verified_img.png'),
              )
            : Container()
      ],
    );
  }
}

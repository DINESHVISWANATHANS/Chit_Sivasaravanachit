import 'package:flutter/material.dart';
import 'package:sivasaravanachit/home/model/chitplans.dart';
import 'package:sivasaravanachit/home/respository/api_functions.dart';
import 'package:sivasaravanachit/utils/constants.dart';

class ChitPage extends StatelessWidget {
  const ChitPage({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    AIPCalling api = AIPCalling();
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
            buildtitle(size,context),
            FutureBuilder(
              future: api.chitplan(), // Assuming this returns a JSON response
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return SizedBox(
                    height: size.height * 0.6,
                    width: size.width,
                    child: Center(
                      child: CircularProgressIndicator(color: maincolor),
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
                  List<MonthlyList> chitValueList = data?.monthlyList ?? [];
                  if (chitValueList.isEmpty) {
                    return Center(
                      child: Text('No chits available'),
                    );
                  }
                  return SingleChildScrollView(
                    child: SizedBox(
                      height: size.height * 0.76,
                      child: ListView.builder(
                        itemCount: chitValueList.length,
                        itemBuilder: (context, index) {
                          final item = chitValueList[index];
                          return builddata(
                              size,
                              item.chitName.toString(),
                              item.noIns.toString(),
                              item.nOSub.toString(),
                              () {},
                              context
                              );
                        },
                      ),
                    ),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Padding builddata(Size size, String amount, String member, String duration,
      VoidCallback function,BuildContext context ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Container(
        height: 50,
        width: size.width,
        decoration: BoxDecoration(
          color: Colors.white,
        ),
        child: Row(
          children: [
            SizedBox(
                width: size.width * 0.3,
                child: Center(
                    child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.currency_rupee,
                      color: Color(0xff1D1D1D),
                      size: 16,
                    ),
                    Text(
                      amount,
                      style: AppTextStyles.chit_2(context),
                    )
                  ],
                ))),
            SizedBox(
                width: size.width * 0.3,
                child: Center(
                    child: Text(
                  member,
                  style: AppTextStyles.chit_2(context),
                ))),
            SizedBox(
                width: size.width * 0.3,
                child: Center(
                    child: Text(
                  duration,
                  style: AppTextStyles.chit_2(context),
                ))),
          ],
        ),
      ),
    );
  }

  Container buildtitle(Size size,BuildContext context) {
    return Container(
      height: 50,
      width: size.width,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: maincolor,
          width: 1,
        ),
      ),
      child: Row(
        children: [
          SizedBox(
              width: size.width * 0.3,
              child: Center(
                  child: Text(
                'Chit value',
                style: AppTextStyles.chit_1(context),
              ))),
          SizedBox(
              width: size.width * 0.3,
              child: Center(
                  child: Text(
                'Member',
                style: AppTextStyles.chit_1(context),
              ))),
          SizedBox(
              width: size.width * 0.3,
              child: Center(
                  child: Text(
                'Duration',
                style: AppTextStyles.chit_1(context),
              ))),
        ],
      ),
    );
  }

  AppBar buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      leading: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Icon(
          Icons.arrow_back_ios_new,
          color: maincolor,
        ),
      ),
      title: Text('Chits', style: AppTextStyles.appBartitile(context)),
      actions: [
        SizedBox(
          height: 30,
          width: 30,
          child: Image.asset('assets/image/notification.png'),
        ),
        const SizedBox(width: 10),
      ],
    );
  }
}

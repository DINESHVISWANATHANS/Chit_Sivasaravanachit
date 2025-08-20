import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SpecialDayPoster extends StatefulWidget {
  const SpecialDayPoster({super.key});

  @override
  State<SpecialDayPoster> createState() => _SpecialDayPosterState();
}

class _SpecialDayPosterState extends State<SpecialDayPoster> {
  DateTime? selectedDate;

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(
          Icons.arrow_back_rounded,
          color: Color(0xff742B88),
          size: 20,
        ),
        title: Text(
          'Special Day Poster',
          style: GoogleFonts.lato(
            fontWeight: FontWeight.w400,
            fontSize: 18,
            color: const Color(0xff742B88),
            height: 19 / 16,
          ),
        ),
      ),
      body: Container(
        height: size.height,
        width: size.width,
        color: const Color(0xffEDEDED),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _ActionButton(
                    icon: Icons.star_border_outlined,
                    label: 'Favorites Poster',
                    onTap: () {
                      // Handle favorite poster action
                    },
                  ),
                  _ActionButton(
                    icon: Icons.delete_outline,
                    label: 'Archived Poster',
                    onTap: () {
                      // Handle archived poster action
                    },
                  ),
                ],
              ),
              const SizedBox(height: 20),
              buildsearchbar(context, size),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Row(
                  children: [
                    Text(
                      'Today Poster',
                      style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                          color: Colors.black,
                          height: 24 / 16),
                    ),
                  ],
                ),
              ),
              buildPoster(
                  size,
                  '',
                  () {},
                  'Human Rights Day',
                  '10-12-2024',
                  'Adopted by the UN: Human Rights Day marks the adoption of the Universal Declaration of Human Rights (UDHR) by the United Nations General Assembly on December 10, 1948.',
                  () {},
                  () {},
                  () {}),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Row(
                  children: [
                    Text(
                      'Yesterday Poster',
                      style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                          color: Colors.black,
                          height: 24 / 16),
                    ),
                  ],
                ),
              ),
              buildPoster(
                  size,
                  '',
                  () {},
                  'International Corruption',
                  '09-12-2024',
                  'Corruption undermines democracy, economic development, and trust in institutions. Together, we can build a future of integrity and transparency.',
                  () {}, () {
                // setState(() {
                //   _showdialogbox(context);
                // });
              }, () {}),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Row(
                  children: [
                    Text(
                      'Older Poster',
                      style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                          color: Colors.black,
                          height: 24 / 16),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 10,
              ),
              SizedBox(
                height: size.height * 0.15,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    posterimage(size, ''),
                    posterimage(size, ''),
                    posterimage(size, ''),
                    posterimage(size, ''),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Padding posterimage(Size size, String image) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Container(
        height: size.height * 0.15,
        width: size.width * 0.3,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.black, width: 1),
          image: DecorationImage(image: NetworkImage(image), fit: BoxFit.fill),
        ),
      ),
    );
  }

  Future<void> _showimagedit(BuildContext context, String image, String name) {
    String? logo = 'with logo'; // Default selection
    String dropdownvalue = 'Mr.';
    final List<String> _dropdownValues = ['Mr.', 'Mrs.'];
    return showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: StatefulBuilder(
            builder: (context, setState) {
              return Container(
                height: 420,
                width: double.infinity,
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  children: [
                    SizedBox(height: 10),
                    SizedBox(
                      height: 130,
                      child: Center(
                        child: Container(
                          width: 130,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              fit: BoxFit.fill,
                              image: NetworkImage(image),
                            ),
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(width: 1, color: Colors.black),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      name,
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w500,
                        fontSize: 15,
                        color: Colors.black,
                        height: 24 / 16,
                      ),
                    ),
                    SizedBox(height: 10),
                    Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Row(
                              children: [
                                Text(
                                  'With Logo',
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 15,
                                    color: Colors.black,
                                    height: 24 / 16,
                                  ),
                                ),
                                Radio<String>(
                                  value: 'with logo',
                                  groupValue: logo,
                                  activeColor: Color(0xff4134CA),
                                  onChanged: (value) {
                                    setState(() {
                                      logo = value!;
                                    });
                                  },
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Text(
                                  'Without Logo',
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 15,
                                    color: Colors.black,
                                    height: 24 / 16,
                                  ),
                                ),
                                Radio<String>(
                                  value: 'without logo',
                                  activeColor: Color(0xff4134CA),
                                  groupValue: logo,
                                  onChanged: (value) {
                                    setState(() {
                                      logo = value!;
                                    });
                                  },
                                ),
                              ],
                            )
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              height: 50,
                              width: 100,
                              child: Container(
                                padding: EdgeInsets.symmetric(horizontal: 10.0),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15.0),
                                  border: Border.all(
                                      color: Color(0xff742B88),
                                      style: BorderStyle.solid,
                                      width: 0.80),
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton(
                                    items: _dropdownValues
                                        .map((value) => DropdownMenuItem(
                                              child: Text(value),
                                              value: value,
                                            ))
                                        .toList(),
                                    onChanged: (String? value) {
                                      setState((){
                                        dropdownvalue=value!;
                                      });
                                    },
                                    isExpanded: false,
                                    value: dropdownvalue,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 50,
                              width: 200,
                              child: TextFormField(
                                decoration: InputDecoration(
                                  labelText: 'Person Name in poster',
                                  labelStyle: GoogleFonts.poppins(
                                      color: Color(0xff616161),
                                      fontSize: 10,
                                      fontWeight: FontWeight.w500),
                                  hintText: 'Enter Your Name',
                                  hintStyle: GoogleFonts.poppins(
                                      color: Color(0xff616161),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(15.0),
                                    borderSide: BorderSide(
                                      color: Color(0xff742B88),
                                      width: 1.0,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(15.0),
                                    borderSide: BorderSide(
                                      color: Color(0xff742B88),
                                      width: 1.0,
                                    ),
                                  ),
                                ),
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                    SizedBox(height: 10),
                    GestureDetector(
                      onTap: () {},
                      child: Container(
                        height: 40,
                        width: 150,
                        decoration: BoxDecoration(
                          color: Color(0xff0073F7),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Center(
                          child: Text(
                            'Save Detail',
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w700,
                              fontSize: 10,
                              color: Colors.white,
                              height: 24 / 16,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    // Action Buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        GestureDetector(
                          onTap: () {
                            // Add download logic here
                          },
                          child: Container(
                            height: 40,
                            width: 150,
                            decoration: BoxDecoration(
                              color: Color(0xff0073F7),
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Center(
                              child: Text(
                                'Download Your Image',
                                style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 10,
                                  color: Colors.white,
                                  height: 24 / 16,
                                ),
                              ),
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            // Add share logic here
                          },
                          child: Container(
                            height: 40,
                            width: 150,
                            decoration: BoxDecoration(
                              color: Color(0xff0073F7),
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Center(
                              child: Text(
                                'Share Your Image',
                                style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 10,
                                  color: Colors.white,
                                  height: 24 / 16,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }

  Future<void> _showdialogbox(BuildContext context, String image, String name) {
    return showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          child: Container(
            height: 250,
            width: 350,
            decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(15)),
            child: Column(
              children: [
                SizedBox(
                  height: 20,
                ),
                SizedBox(
                  height: 130,
                  child: Center(
                    child: Container(
                      width: 130,
                      decoration: BoxDecoration(
                          image: DecorationImage(
                              fit: BoxFit.fill, image: NetworkImage(image)),
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(width: 1, color: Colors.black)),
                    ),
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      name,
                      style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          fontSize: 15,
                          color: Colors.black,
                          height: 24 / 16),
                    ),
                  ],
                ),
                SizedBox(
                  height: 10,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Container(
                      height: 40,
                      width: 150,
                      decoration: BoxDecoration(
                          color: Color(0xff0073F7),
                          borderRadius: BorderRadius.circular(5)),
                      child: Center(
                        child: Text(
                          'Download Original Image',
                          style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w700,
                              fontSize: 10,
                              color: Colors.white,
                              height: 24 / 16),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () => _showimagedit(context, image, name),
                      child: Container(
                        height: 40,
                        width: 150,
                        decoration: BoxDecoration(
                            color: Color(0xff0073F7),
                            borderRadius: BorderRadius.circular(5)),
                        child: Center(
                          child: Text(
                            'Edit Image',
                            style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w700,
                                fontSize: 10,
                                color: Colors.white,
                                height: 24 / 16),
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

  Padding buildPoster(
      Size size,
      String image,
      Function fun1,
      String title,
      String data,
      String content,
      Function star,
      Function download,
      Function share) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Container(
        height: size.height * 0.2,
        width: size.width * 0.9,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15), color: Colors.white),
        child: Row(
          children: [
            SizedBox(
              width: 5,
            ),
            SizedBox(
              height: size.height * 0.16,
              width: size.width * 0.3,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Container(
                    height: size.height * 0.13,
                    width: size.width * 0.28,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.black, width: 1),
                      image: DecorationImage(
                          image: NetworkImage(image), fit: BoxFit.fill),
                    ),
                  ),
                  SizedBox(
                    height: 2,
                  ),
                  Text(
                    'View Full Size',
                    style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w500,
                        fontSize: 12,
                        color: Color(0xff6565EC),
                        height: 10 / 12,
                        decoration: TextDecoration.underline,
                        decorationColor: Color(0xff6565EC)),
                  ),
                ],
              ),
            ),
            SizedBox(
              width: 5,
            ),
            Container(
              height: size.height * 0.15,
              width: 1,
              color: Color(0xffEDEDED),
            ),
            SizedBox(
              height: size.height * 0.16,
              width: size.width * 0.56,
              child: Column(
                children: [
                  SizedBox(
                    height: 40,
                    width: size.width * 0.5,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                            width: size.width * 0.4,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  title,
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 13,
                                    color: Color(0xff000000),
                                    height: 12 / 12,
                                  ),
                                ),
                                Text(
                                  data,
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 13,
                                    color: Color(0xff000000),
                                    height: 12 / 12,
                                  ),
                                ),
                              ],
                            )),
                        Icon(
                          Icons.star_border_outlined,
                          color: const Color(0xff742B88),
                          size: 22,
                        )
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: SizedBox(
                      height: size.height * 0.08,
                      child: Text(
                        content,
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          fontSize: 11.2,
                          color: Color(0xff615C5C),
                          height: 12 / 12,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 3,
                  ),
                  SizedBox(
                    height: 30,
                    width: size.width * 0.5,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () => _showdialogbox(context, image, title),
                          child: Container(
                            height: 30,
                            width: size.width * 0.23,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: const Color(0xff742B88),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Icon(
                                  Icons.file_download_outlined,
                                  color: Colors.white,
                                  size: 18,
                                ),
                                Text(
                                  'Download',
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w400,
                                    fontSize: 11.2,
                                    color: Colors.white,
                                    height: 12 / 12,
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                        Container(
                          height: 30,
                          width: size.width * 0.23,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: const Color(0xff742B88),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Icon(
                                textDirection: TextDirection.rtl,
                                Icons.reply,
                                color: Colors.white,
                                size: 18,
                              ),
                              Text(
                                'Share post',
                                style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 11.2,
                                  color: Colors.white,
                                  height: 12 / 12,
                                ),
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Padding buildsearchbar(BuildContext context, Size size) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            'Select Date',
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              fontSize: 15,
              color: const Color(0xff000000),
              height: 18 / 15,
            ),
          ),
          SizedBox(
            width: 5,
          ),
          _DatePickerButton(
            label: selectedDate != null
                ? '${selectedDate!.day}-${selectedDate!.month}-${selectedDate!.year}'
                : 'Enter Date',
            onTap: () => _selectDate(context),
          ),
          SizedBox(
            width: 15,
          ),
          GestureDetector(
            child: Container(
              height: 30,
              width: size.width * 0.2,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.black, width: 1)),
              child: Center(
                child: Text(
                  'Search',
                  style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                      color: Color(0xff742B88),
                      height: 18 / 15),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 40,
        width: MediaQuery.of(context).size.width * 0.45,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: const Color(0xffFFFFFF),
          border: Border.all(color: const Color(0xffBEBCBC)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Icon(icon, size: 20, color: const Color(0xff742B88)),
            Text(
              label,
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w400,
                fontSize: 15,
                color: const Color(0xff000000),
                height: 18 / 15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DatePickerButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _DatePickerButton({
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 15),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black),
          borderRadius: BorderRadius.circular(5),
        ),
        child: Row(
          children: [
            Text(
              label,
              style: const TextStyle(fontSize: 16, color: Colors.black),
            ),
            SizedBox(
              width: 30,
            ),
            Icon(
              Icons.calendar_month_outlined,
              color: Colors.black,
              size: 20,
            )
          ],
        ),
      ),
    );
  }
}

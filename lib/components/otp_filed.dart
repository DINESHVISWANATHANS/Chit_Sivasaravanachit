import 'package:flutter/material.dart';
import 'package:sivasaravanachit/utils/constants.dart';

class OtpInputField extends StatefulWidget {
  final TextEditingController otpController;
  final int otpLength;
  final String? Function(String?)? validator;

  const OtpInputField({
    super.key,
    required this.otpController,
    this.otpLength = 6,
    this.validator,
  });

  @override
  _OtpInputFieldState createState() => _OtpInputFieldState();
}

class _OtpInputFieldState extends State<OtpInputField> {
  List<TextEditingController> _controllers = [];

  @override
  void initState() {
    super.initState();

    _controllers =
        List.generate(widget.otpLength, (_) => TextEditingController());

    if (widget.otpController.text.isNotEmpty) {
      for (int i = 0; i < widget.otpController.text.length; i++) {
        _controllers[i].text = widget.otpController.text[i];
      }
    }
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _updateOtpController() {
    String otp = _controllers.map((controller) => controller.text).join();
    widget.otpController.text = otp;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(widget.otpLength, (index) {
        return SizedBox(
          width: 50,
          child: TextFormField(
            maxLength: 1,
            textAlign: TextAlign.center,
            keyboardType: TextInputType.number,
            controller: _controllers[index],
            decoration: InputDecoration(
                filled: true,
                counterText: "",
                fillColor: Color(0xffFFF6DA).withAlpha(10),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(
                    color: maincolor,
                    width: 1,
                  ),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: const BorderSide(
                      color: Color.fromARGB(220, 42, 166, 69), width: 2),
                ),
                errorStyle: TextStyle(color: maincolor)),
            onChanged: (value) {
              if (value.isNotEmpty && int.tryParse(value) != null) {
                if (index < widget.otpLength - 1) {
                  FocusScope.of(context).nextFocus();
                }
              } else if (value.isEmpty && index > 0) {
                FocusScope.of(context).previousFocus();
              }
              _updateOtpController();
            },
          ),
        );
      }),
    );
  }
}

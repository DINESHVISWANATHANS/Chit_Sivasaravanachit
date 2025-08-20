import 'package:flutter/material.dart';
import 'package:sivasaravanachit/utils/constants.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.black)),
            child: Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                      color: maincolor, borderRadius: BorderRadius.circular(15)),
                  child: Center(
                    child: Text(
                      'Chit History',
                      style: AppTextStyles.history_1(context),
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                      color: maincolor, borderRadius: BorderRadius.circular(15)),
                  child: Center(
                    child: Text(
                      'Payment History',
                      style:AppTextStyles.history_1(context),
                    ),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}

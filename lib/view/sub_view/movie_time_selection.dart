
// Date Selector Widget
import 'package:flutter/material.dart';
import 'package:meachinetest/settings/colors.dart';

class DateSelector extends StatelessWidget {
  final String label;
  final String label2;
  final bool selected;

  DateSelector({required this.label, required this.selected, required this.label2});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(right: 8),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 13),
        decoration: BoxDecoration(
          color: selected ? Colors.white : PColors.detailsBottomSheet,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          spacing: 6,
          children: [
            Text(
              label,
              style: TextStyle(
                  color: selected ? Colors.black : Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 13),
            ),
            Text(
              label2,
              style: TextStyle(
                  color: selected ? Colors.black : Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}

// Time Slot Widget
class TimeSlot extends StatelessWidget {
  final String label;
  final bool selected;

  TimeSlot({required this.label, required this.selected});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      child: ElevatedButton(
        child: Text(label, style: TextStyle(color: selected ? Colors.black : Colors.white)),
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(9)
          ),
          backgroundColor: selected ? PColors.whitecolor : PColors.whitecolor.withOpacity(0.1),
          elevation: selected ? 5 : 0,
          padding: EdgeInsets.symmetric(horizontal: 21, vertical: 13),
          side: BorderSide(color: PColors.whitecolor.withOpacity(0.2))
        ),
      ),
    );
  }
}

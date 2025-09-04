import 'package:flutter/material.dart';
import 'package:meachinetest/settings/colors.dart';
import 'package:meachinetest/view/sub_view/movie_time_selection.dart';
import 'package:meachinetest/view/ticket_page.dart';

class DetailsBottomSheet extends StatelessWidget {
  DetailsBottomSheet({super.key});
  final List<String> dates = [
    '12 Fri',
    '13 Sat',
    '14 Sun',
    '15 Mon',
    '16 Thu',
    '17 Fri',
    '18 Fri',
  ];
  final List<String> showTimes = [
    '09:40 AM',
    '01:40 PM',
    '04:40 PM',
    '06:40 PM',
    '10:40 PM',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: PColors.detailsBottomSheet,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(18),
          topRight: Radius.circular(18),
        ),
      ),
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: dates.map((date) {
                return DateSelector(
                  label: date.split(' ').first,
                  selected: date == '15 Mon',
                  label2: date.split(' ').last,
                );
              }).toList(),
            ),
          ),
          SizedBox(height: 18),
          Wrap(
            spacing: 10,
            children: showTimes.map((time) {
              return TimeSlot(label: time, selected: time == '09:40 AM');
            }).toList(),
          ),
          SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.all(Colors.redAccent),
                padding: MaterialStateProperty.all(
                  EdgeInsets.symmetric(vertical: 18),
                ),
              ),
              child: Text(
                'BOOK NOW',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => BookingSuccessfulScreen()),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:frontend/utils/getweekdays.dart';
import 'package:intl/intl.dart';

class DateSelector extends StatefulWidget {
  const DateSelector({super.key});

  @override
  State<DateSelector> createState() => _DateSelectorState();
}

class _DateSelectorState extends State<DateSelector> {
  int weekOffset=0;
  DateTime? selectedDate;

  @override
  void initState() {
    super.initState();
    // Initialize selected date to today (date only, no time)
    final now = DateTime.now();
    selectedDate = DateTime(now.year, now.month, now.day);
  }

  bool _isSameDate(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  @override
  Widget build(BuildContext context) {
    final weekDays=getWeekDays(weekOffset);
    final monthName=DateFormat('MMMM').format(weekDays[0]);

    return Column(children: [
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(onPressed: (){
              setState(() {
                weekOffset--;
              });
            }, icon:Icon(Icons.arrow_back_ios)),
            Text(monthName,style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),
            IconButton(onPressed: (){
              setState(() {
                weekOffset++;
              });
            }, icon:Icon(Icons.arrow_forward_ios)),
          ],
        ),

      ),
      SizedBox(
        height: 50,
        child: Row(
          children: weekDays.map((day) {
            final dayDateOnly = DateTime(day.year, day.month, day.day);
            final isSelected = selectedDate != null && _isSameDate(dayDateOnly, selectedDate!);
            
            return Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4.0),
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedDate = dayDateOnly;
                    });
                  },
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.deepOrangeAccent : Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            day.day.toString(),
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: isSelected ? Colors.white : Colors.black,
                            ),
                          ),
                          Text(
                            DateFormat('E').format(day),
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: isSelected ? Colors.white : Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
      
    ],);
  }
}
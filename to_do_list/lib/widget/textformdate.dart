import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:to_do_list/app_color.dart';

class Textformdate extends StatefulWidget {
  final TextEditingController controller;
  const Textformdate({super.key, required this.controller});

  @override
  State<Textformdate> createState() => _TextformdateState();
}

class _TextformdateState extends State<Textformdate> {
  DateTime? selectedDate;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      readOnly: true,
      controller: widget.controller,
      decoration: InputDecoration(
        hintText: "Chosse the date...",
        suffixIcon: Icon(Icons.date_range_outlined, color: AppColor.primary),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20.r),
          borderSide: BorderSide(width: 3.w, color: AppColor.darkText),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20.r),
          borderSide: BorderSide(width: 3.w, color: AppColor.darkText),
        ),
      ),

      onTap: () async {
        DateTime? date = await showDatePicker(
          context: context,

          firstDate: DateTime(1900),
          lastDate: DateTime(2100),
          initialDate: DateTime.now(),
        );
        if (date == null) return;

        TimeOfDay? time = await showTimePicker(
          context: context,
          initialTime: TimeOfDay.now(),
        );
        if (time == null) return;

        DateTime dateTime = DateTime(
          date.year,
          date.month,
          date.day,
          time.hour,
          time.minute,
        );

        setState(() {
          selectedDate = dateTime;

          widget.controller.text =
              "${dateTime.day}/${dateTime.month}/${dateTime.year}\n"
              "${time.format(context)}";
        });
      },
    );
  }
}

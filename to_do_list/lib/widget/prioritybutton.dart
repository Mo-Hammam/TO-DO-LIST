import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:to_do_list/app_color.dart';

class Prioritybutton extends StatefulWidget {
  final Function(String) onchanged;
  const Prioritybutton({super.key, required this.onchanged});

  @override
  State<Prioritybutton> createState() => _PrioritybuttonState();
}

class _PrioritybuttonState extends State<Prioritybutton> {
  String firstChoice = "Low";

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<String>(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.resolveWith<Color>((states) {
          if (states.contains((WidgetState.selected))) {
            switch (firstChoice) {
              case "Low":
                return Colors.green;
              case "Medium":
                return Colors.blue;
              case "High":
                return Colors.red;
              default:
                return AppColor.primary;
            }
          }
          return AppColor.lightpurple;
        }),

        textStyle: WidgetStatePropertyAll<TextStyle>(
          TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
        ),

        foregroundColor: WidgetStateColor.resolveWith((states) {
          if (states.contains((WidgetState.selected))) {
            Color getPriorityBackground(String pri) {
              switch (pri) {
                case "Low":
                  return Colors.green;
                case "Medium":
                  return Colors.blue;
                case "High":
                  return Colors.red;
                default:
                  return Colors.grey;
              }
            }
          }
          return AppColor.darkText;
        }),
      ),

      segments: [
        ButtonSegment(value: "Low", label: Text("Low")),
        ButtonSegment(value: "Medium", label: Text("Medium")),
        ButtonSegment(value: "High", label: Text("High")),
      ],
      selected: {firstChoice},
      onSelectionChanged: (value) {
        setState(() {
          firstChoice = value.first;
        });

        widget.onchanged(firstChoice);
      },
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:to_do_list/Screens/taskdetails.dart';
import 'package:to_do_list/app_color.dart';

class Customtile extends StatefulWidget {
  final String title;
  final String priority;
  final String date;
  final String decrp;
  final int id;
  final String status;
  final VoidCallback readData;
  final double progress;

  final bool isCompleted;
  final ValueChanged<bool> onchanged;

  const Customtile({
    super.key,
    required this.title,

    required this.priority,
    required this.date,
    required this.isCompleted,
    required this.onchanged,
    required this.decrp,
    required this.id,
    required this.readData,
    required this.status,
    required this.progress,
  });

  @override
  State<Customtile> createState() => _CustomtileState();
}

class _CustomtileState extends State<Customtile> {
  Color getPriorityBackground(String pri) {
    switch (pri) {
      case "Low":
        return const Color(0xFFD4F6E3);
      case "Medium":
        return const Color(0xFFD4E5F6);
      case "High":
        return const Color(0xFFFAD4D4);
      default:
        return Colors.grey;
    }
  }

  Color getPriorityColor(String priority) {
    switch (priority) {
      case "Low":
        return const Color(0xFF0F6836);
      case "Medium":
        return const Color(0xFF245A9B);
      case "High":
        return const Color(0xFFB71C1C);
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => Taskdetails(
              status: widget.status,
              title: widget.title,
              date: widget.date,
              priority: widget.priority,
              decrip: widget.decrp,
              progress: widget.progress,
              id: widget.id,
              readData: widget.readData,
            ),
          ),
        );
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15.r),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.15),
              blurRadius: 5,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            // Priority
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: getPriorityBackground(widget.priority),
                borderRadius: BorderRadius.circular(100),
              ),
              child: Text(
                widget.priority,
                style: TextStyle(
                  color: getPriorityColor(widget.priority),
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),

            // Title and Status
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                // mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    widget.title,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,

                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 22.sp,
                      color: widget.isCompleted
                          ? Colors.grey
                          : AppColor.primary,
                      decoration: widget.isCompleted
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                      decorationColor: AppColor.darkText,
                      decorationThickness: 2,
                      decorationStyle: TextDecorationStyle.wavy,
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.calendar_month_rounded, size: 35.h),
                            SizedBox(width: 5.w),
                            Text(
                              widget.date,
                              style: TextStyle(
                                fontWeight: FontWeight.w900,
                                fontSize: 16.sp,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),

                        Text(
                          widget.status,
                          style: TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 15.sp,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Checkbox
            Checkbox(
              value: widget.isCompleted,
              onChanged: (value) {
                setState(() {
                  widget.onchanged(value ?? false);
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}

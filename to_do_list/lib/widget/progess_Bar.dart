import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:to_do_list/app_color.dart';

// ignore: must_be_immutable
class Linearprogress extends StatefulWidget {
  final Function(double) onBack; //  return value of Progress
  final double progress;
  Linearprogress({super.key, required this.onBack, required this.progress});

  @override
  State<Linearprogress> createState() => _MyappState();
}

class _MyappState extends State<Linearprogress> {
  late double currentProgress;

  @override
  void initState() {
    super.initState();
    currentProgress = widget.progress;
  }

  //   0.5
  Color changeColor(double value) {
    if (value <= 0.34) {
      return const Color(0xFFFF1744);
    } else if (value <= 0.68) {
      return const Color(0xFFFF9100);
    } else {
      return AppColor.primary;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,

        children: [
          LinearProgressIndicator(
            value: currentProgress.clamp(0, 1),
            color: changeColor(currentProgress),
            borderRadius: BorderRadius.circular(50),
            minHeight: 30,
          ),
          SizedBox(height: 10.h),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                iconSize: 20.sp,
                color: AppColor.background,
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(AppColor.primary),
                ),
                onPressed: () {
                  setState(() {
                    currentProgress = (0.34 + currentProgress).clamp(0, 1);
                    widget.onBack(currentProgress);
                  });
                },
                icon: Icon(Icons.add),
              ),
              IconButton(
                iconSize: 20.sp,
                color: AppColor.background,
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(AppColor.primary),
                ),
                onPressed: () {
                  setState(() {
                    currentProgress = (currentProgress - 0.34).clamp(0.0, 1.0);
                    widget.onBack(currentProgress);
                  });
                },
                icon: Icon(Icons.remove),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:to_do_list/app_color.dart';

class IconText extends StatelessWidget {
  final Icon icon;
  final String name;

  const IconText({super.key, required this.icon, required this.name});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon.icon, color: AppColor.primary, size: 27.sp),
        Text(
          name,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25.sp),
        ),
      ],
    );
  }
}

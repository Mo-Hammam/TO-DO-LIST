import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:to_do_list/app_color.dart';

class Customtext extends StatelessWidget {
  final String name;
  final int isExpanded;
  final bool multi;
  final TextEditingController controller;
  const Customtext({
    super.key,
    required this.name,
    required this.isExpanded,
    required this.controller,
    required this.multi,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLines: multi ? 3 : 1,
      minLines: multi ? 3 : 1,
      controller: controller,
      textInputAction: multi ? TextInputAction.newline : TextInputAction.next,
      keyboardType: multi ? TextInputType.multiline : null,
      decoration: InputDecoration(
        hintText: name,

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20.r),
          borderSide: BorderSide(width: 3.w, color: AppColor.darkText),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20.r),
          borderSide: BorderSide(width: 3.w, color: AppColor.lightpurple),
        ),
      ),
    );
  }
}

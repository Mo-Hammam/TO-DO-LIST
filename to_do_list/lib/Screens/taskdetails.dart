import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:to_do_list/app_color.dart';
import 'package:to_do_list/networking/database.dart';
import 'package:to_do_list/widget/customerDialog.dart';
import 'package:to_do_list/widget/progess_Bar.dart';

class Taskdetails extends StatefulWidget {
  final String title;
  final VoidCallback readData;
  final int id;
  final String priority;
  final String date;
  final double progress;
  final String decrip;
  final String status;
  const Taskdetails({
    super.key,
    required this.title,

    required this.priority,
    required this.date,
    required this.decrip,
    required this.id,
    required this.readData,
    required this.status,
    required this.progress,
  });

  @override
  State<Taskdetails> createState() => _TaskdetailsState();
}

class _TaskdetailsState extends State<Taskdetails> {
  double progress = 0;
  late String currentTitle;
  late String currentDescrp;
  Databasesql databasesql = Databasesql();
  @override
  void initState() {
    widget.readData;
    progress = statusToProgress(widget.status);
    super.initState();
  }

  double statusToProgress(String status) {
    switch (status) {
      case "Pending":
        return 0.0;

      case "In progress":
        return 0.5;

      case "Completed":
        return 1.0;

      default:
        return 0.0;
    }
  }

  Future<void> updateStatus(double value) async {
    String newStatus;

    if (value == 0) {
      newStatus = "Pending";
    } else if (value < 1.0) {
      newStatus = "In progress";
    } else if (value < 1.0) {
      newStatus = "In progress";
    } else {
      newStatus = "Completed";
    }

    setState(() {
      progress = value;
    });

    int response = await databasesql.updateBase("""UPDATE task SET
      Status = '$newStatus',
      progress ='$progress' 
      WHERE id = ${widget.id}
      
      
      """);

    if (response > 0) {
      widget.readData();
    }
  }

  Color colorBackground(String pri) {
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

  Color colorText(String priority) {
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
    Databasesql databasesql = Databasesql();

    return Scaffold(
      backgroundColor: AppColor.lightpurple,
      appBar: AppBar(
        title: Text(
          "Task Details",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 40.sp),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: REdgeInsets.all(20),
        child: Card(
          elevation: 5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Padding(
            padding: REdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Text(
                      "Title:",
                      style: TextStyle(
                        fontSize: 20.sp,
                        decorationStyle: TextDecorationStyle.solid,
                        color: Colors.black,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    SelectableText(
                      textAlign: TextAlign.right,
                      widget.title,
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 30.sp,
                        color: AppColor.primary,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 10.h),

                Row(
                  children: [
                    Text(
                      "Priority:",
                      style: TextStyle(
                        fontSize: 20.sp,
                        decorationStyle: TextDecorationStyle.solid,
                        color: Colors.black,
                        fontWeight: FontWeight.w900,
                      ),
                    ),

                    SizedBox(width: 5.w),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 6.h,
                      ),
                      decoration: BoxDecoration(
                        color: colorBackground(widget.priority),
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Text(
                        widget.priority,
                        style: TextStyle(
                          color: colorText(widget.priority),
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 15.h),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: widget.date,
                        style: TextStyle(
                          decoration: TextDecoration.none,
                          fontSize: 20.sp,
                          color: AppColor.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                    text: "Date:",
                    style: TextStyle(
                      fontSize: 20.sp,
                      decorationStyle: TextDecorationStyle.solid,
                      color: Colors.black,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),

                SizedBox(height: 10.h),

                //   To_Do make text able to copy
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: widget.decrip,
                        style: TextStyle(
                          decoration: TextDecoration.none,
                          fontSize: 15.sp,
                          color: AppColor.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                    text: "desp:",
                    style: TextStyle(
                      fontSize: 20.sp,
                      decorationStyle: TextDecorationStyle.solid,
                      color: Colors.black,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),

                SizedBox(height: 5.h),
                Text(
                  "Status",
                  style: TextStyle(
                    fontSize: 20.sp,
                    decorationStyle: TextDecorationStyle.solid,
                    color: Colors.black,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                Linearprogress(
                  progress: widget.progress,
                  onBack: (value) {
                    updateStatus(value);
                  },
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    OutlinedButton(
                      style: ButtonStyle(),

                      onPressed: () async {
                        int response = await databasesql.deleteBase("""

                          delete from task where id=${widget.id}

                           """);

                        if (response > 0) {
                          Navigator.pop(context);
                        }

                        widget.readData();
                      },
                      child: Row(
                        children: [
                          Icon(Icons.delete, color: Colors.red),
                          Text(
                            "Delete Task",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.red,
                              fontSize: 15.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                    OutlinedButton(
                      style: ButtonStyle(
                        backgroundColor: WidgetStatePropertyAll(Colors.blue),
                      ),

                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) => Customerdialog(
                            id: widget.id,
                            onRefresh: widget.readData,
                          ),
                        );
                        widget.readData();
                      },
                      child: Row(
                        children: [
                          Icon(Icons.edit, color: Colors.white),
                          SizedBox(width: 2.w),
                          Text(
                            "Edit Task",
                            style: TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 15.sp,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

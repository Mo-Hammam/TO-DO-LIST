import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:to_do_list/Screens/viewTask.dart';
import 'package:to_do_list/networking/database.dart';
import 'package:to_do_list/widget/CustomText.dart';
import 'package:to_do_list/app_color.dart';
import 'package:to_do_list/widget/icon_text.dart';
import 'package:to_do_list/widget/prioritybutton.dart';
import 'package:to_do_list/widget/textformdate.dart';

class Addtask extends StatefulWidget {
  const Addtask({super.key});

  @override
  State<Addtask> createState() => _AddtaskState();
}

class _AddtaskState extends State<Addtask> {
  TextEditingController conNameTitle = TextEditingController();
  TextEditingController conDescp = TextEditingController();
  TextEditingController conDate = TextEditingController();

  @override
  Widget build(BuildContext context) {
    Databasesql databasesql = Databasesql();
    String priority = "Low"; //    The First Value To Priority
    String status = "notStarted"; //    The First Value To Status
    int progress = 0;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,

        toolbarHeight: 128.h,
        flexibleSpace: Image.asset("image/Header.png"),
        backgroundColor: Color(0xff7050E8),
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              IconText(icon: Icon(Icons.calendar_month), name: "TaskName"),

              Customtext(
                name: "Enter task title.....",
                isExpanded: 1,
                multi: false,
                controller: conNameTitle,
              ),
              SizedBox(height: 10.h),

              IconText(
                icon: Icon(Icons.description_outlined),
                name: "Description",
              ),
              Customtext(
                name: "Add more details...",
                multi: true,
                isExpanded: 3,
                controller: conDescp,
              ),

              SizedBox(height: 10.h),
              IconText(icon: Icon(Icons.bolt_sharp), name: "Priority"),
              Prioritybutton(
                onchanged: (value) {
                  priority = value;
                },
              ),
              SizedBox(height: 10.h),
              IconText(icon: Icon(Icons.date_range), name: "Start Date"),

              SizedBox(height: 5.h),
              Textformdate(controller: conDate),

              SizedBox(height: 25.h),
              MaterialButton(
                color: AppColor.primary,
                padding: REdgeInsets.all(20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30.r),
                ),
                textColor: Colors.white,
                onPressed: () async {
                  if (conNameTitle.text.isEmpty ||
                      conDescp.text.isEmpty ||
                      conDate.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          "Please Enter the Value...",
                          style: TextStyle(fontSize: 20.sp),
                        ),
                        backgroundColor: Colors.red,
                        duration: Duration(milliseconds: 1500),
                      ),
                    );
                  } else {
                    int response = await databasesql.insertBase(
                      """insert into task
                 (title,descp,date,priority,status,progress) values(?,?,?,?,?,?)
                 
                 
                 """,
                      [
                        conNameTitle.text,
                        conDescp.text,
                        conDate.text,
                        priority,
                        status,
                        progress,
                      ],
                    );

                    print(response);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Viewtask(
                          titleView: conNameTitle.text,
                          descrpview: conDescp.text,
                          dateview: conDate.text,
                          descpview: conDescp.text,
                        ),
                      ),
                    );
                  }
                },
                child: Text(
                  "Save Task",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20.sp,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

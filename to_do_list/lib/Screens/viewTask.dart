import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:to_do_list/Screens/addTask.dart';
import 'package:to_do_list/app_color.dart';
import 'package:to_do_list/networking/database.dart';
import 'package:to_do_list/widget/customtile.dart';

class Viewtask extends StatefulWidget {
  final String? titleView;
  final String? descrpview;
  final String? dateview;
  final String? descpview;

  const Viewtask({
    super.key,
    this.descrpview,
    this.titleView,
    this.dateview,
    this.descpview,
  });

  @override
  State<Viewtask> createState() => _ViewtaskState();
}

class _ViewtaskState extends State<Viewtask> {
  Databasesql databasesql = Databasesql();

  List<Map> tasksDisplay = [];

  List<bool> completedListCheck = [];

  Future<void> readData() async {
    List<Map> task = await databasesql.selectBase("select *from task");
    setState(() {
      tasksDisplay = task;
      completedListCheck = List.filled(task.length, false);
    });
  }

  @override
  void initState() {
    readData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.lightpurple,
      body: Padding(
        padding: const EdgeInsets.all(15),

        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12.0,
                      vertical: 6.0,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFD4F6E3),
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Text(
                      'Completed ${completedListCheck.where((element) => element).length}',
                      style: TextStyle(
                        color: Color(0xFF0F6836),
                        fontSize: 20.0,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Text(
                    "Tasks ${tasksDisplay.length}",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 25.sp,
                      color: AppColor.darkText,
                    ),
                  ),
                ],
              ),
              // SizedBox(height: 5.h),
              Divider(),
              SizedBox(height: 5.h),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Today's Tasks",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 30.sp,
                          color: AppColor.darkText,
                        ),
                      ),

                      Icon(Icons.home, size: 40.sp, color: AppColor.primary),
                    ],
                  ),
                  SizedBox(
                    height: 450.h,
                    child: ListView.separated(
                      itemBuilder: (context, index) => Customtile(
                        id: tasksDisplay[index]['id'],
                        progress:
                            (tasksDisplay[index]['progress'] as num?)
                                ?.toDouble() ??
                            0.0,
                        readData: readData,
                        title: tasksDisplay[index]['title'].toString(),
                        status: tasksDisplay[index]['Status'].toString(),
                        priority: tasksDisplay[index]['priority'].toString(),
                        date: tasksDisplay[index]['date'].toString(),
                        decrp: tasksDisplay[index]['descp'].toString(),

                        isCompleted: completedListCheck[index],
                        onchanged: (value) {
                          setState(() {
                            completedListCheck[index] = value;
                          });
                        },
                      ),
                      separatorBuilder: (context, index) =>
                          SizedBox(height: 10.h),
                      itemCount: tasksDisplay.length,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 40.h),
              Center(
                child: MaterialButton(
                  color: AppColor.primary,
                  padding: REdgeInsets.all(20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30.r),
                  ),
                  textColor: Colors.white,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Addtask()),
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Add New Task",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20.sp,
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Icon(Icons.add),
                    ],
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

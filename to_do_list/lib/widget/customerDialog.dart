import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:to_do_list/Screens/viewTask.dart';
import 'package:to_do_list/app_color.dart';
import 'package:to_do_list/networking/database.dart';
import 'package:to_do_list/widget/CustomText.dart';
import 'package:to_do_list/widget/textformdate.dart';

class Customerdialog extends StatelessWidget {
  final int id;
  final VoidCallback onRefresh;

  Customerdialog({super.key, required this.id, required this.onRefresh});

  @override
  Widget build(BuildContext context) {
    Databasesql databasesql = Databasesql();
    TextEditingController controllerNameEdit = TextEditingController();
    TextEditingController controllerDescrpEdit = TextEditingController();
    TextEditingController controlleDateEdit = TextEditingController();

    //  edit date
    return AlertDialog(
      backgroundColor: AppColor.lightpurple,
      title: Text("Edit the title, Description,Date"),
      content: Column(
        children: [
          Customtext(
            name: "Edit Your Name",
            isExpanded: 1,
            multi: false,
            controller: controllerNameEdit,
          ),
          SizedBox(height: 20.h),
          Customtext(
            name: "Edit Your Descrp",
            isExpanded: 3,
            multi: true,
            controller: controllerDescrpEdit,
          ),
          SizedBox(height: 20.h),

          Textformdate(controller: controlleDateEdit),
        ],
      ),
      actions: [
        FilledButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text("Canel"),
        ),
        SizedBox(width: 20.w),
        FilledButton(
          onPressed: () async {
            String title = controllerNameEdit.text.trim();
            String desp = controllerDescrpEdit.text.trim();
            String date = controlleDateEdit.text.trim();

            String query = "";

            if (title.isNotEmpty && desp.isEmpty && date.isEmpty) {
              query = "UPDATE task SET title='$title' WHERE id=$id";
            } else if (title.isEmpty && desp.isNotEmpty && date.isEmpty) {
              query = "UPDATE task SET descp='$desp' WHERE id=$id";
            } else if (title.isEmpty && desp.isEmpty && date.isNotEmpty) {
              query = "UPDATE task SET date='$date' WHERE id=$id";
            } else if (title.isNotEmpty && desp.isNotEmpty && date.isEmpty) {
              query =
                  """
                    UPDATE task SET title='$title', descp='$desp'
                    WHERE id=$id
                  """;
            } else if (title.isNotEmpty && desp.isEmpty && date.isNotEmpty) {
              query =
                  """
                UPDATE task SET title='$title', date='$date'
                WHERE id=$id
              """;
            } else if (title.isEmpty && desp.isNotEmpty && date.isNotEmpty) {
              query =
                  """
              UPDATE task SET descp='$desp', date='$date'
              WHERE id=$id
            """;
            } else if (title.isNotEmpty && desp.isNotEmpty && date.isNotEmpty) {
              query =
                  """
              UPDATE task
              SET title='$title', descp='$desp', date='$date'
              WHERE id=$id
            """;
            } else {
              // لو كل الخانات فاضية، مفيش تعديل
              return;
            }

            // نفّذ الاستعلام اللي اتكوّن فوق
            int response = await databasesql.updateBase(query);

            if (response > 0) {
              onRefresh();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => Viewtask()),
              );
            }
          },
          child: Text("Save"),
        ),
      ],
    );
  }
}

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:postgres/postgres.dart';
import '../db/connection.dart';

class ReserveDialog extends StatelessWidget {
  int? month;
  int? day;
  List<bool> isChecked;
  List<String> class_time = [
    "9:20",
    "10:20",
    "11:20",
    "12:20",
    "14:10",
    "15:10",
    "16:10",
    "17:10",
    "18:10",
    "19:10",
    "20:10"
  ];

  ReserveDialog(
      {required this.month, required this.day, required this.isChecked});

  @override
  Widget build(BuildContext context) {
    return CupertinoAlertDialog(
      title: Text("以下で登録を確定しますか？"),
      content: Container(
          alignment: Alignment.topLeft,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "$month月$day日",
              ),
              for (int i = 0; i < 10; i++)
                if (isChecked[i]) Text("・${i + 1}限（${class_time[i]}～）")
            ],
          )),
      actions: <Widget>[
        CupertinoDialogAction(
          child: Text('いいえ'),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        CupertinoDialogAction(
          child: Text('はい'),
          onPressed: () async {
            var connection = createConnection();
            try {
              await connection.open();
              for (int i = 0; i < 10; i++) {
                if (isChecked[i]) {
                  await connection.query(
                      'INSERT INTO reserve_date (month, day, period) values($month, $day, ${i + 1})');
                }
              }
              connection.close();
            } catch (e) {
              await showDialog(
                  context: context,
                  builder: (__) {
                    return AlertDialog(
                      title: Text(e.toString()),
                      actions: <Widget>[
                        ElevatedButton(
                          child: Text('OK'),
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                        ),
                      ],
                    );
                  });
            }
            Navigator.of(context).pop();
          },
        )
      ],
    );
  }
}

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:postgres/postgres.dart';
import '../db/connection.dart';

class DeleteDialog extends StatelessWidget {
  List<bool> isChecked;
  List<List<dynamic>> results;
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

  DeleteDialog({required this.isChecked, required this.results});

  @override
  Widget build(BuildContext context) {
    return CupertinoAlertDialog(
      title: Text("以下で削除を確定しますか？"),
      content: Container(
          alignment: Alignment.topLeft,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (int i = 0; i < results.length; i++) ...{
                if (isChecked[i])
                  Text(
                    "${results[i][1]}月${results[i][2]}日 ${results[i][3]}限（${class_time[results[i][3] - 1]}～）",
                  ),
              }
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
              for (int i = 0; i < results.length; i++) {
                if (isChecked[i]) {
                  await connection.query(
                      'DELETE FROM reserve_date WHERE month = ${results[i][1]} AND day = ${results[i][2]} AND period = ${results[i][3]}');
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

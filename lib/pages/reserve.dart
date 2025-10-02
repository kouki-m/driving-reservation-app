import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../dialog/reserve_dialog.dart';

class Reserve extends StatefulWidget {
  // 画面遷移元からのデータを受け取る変数
  @override
  State<Reserve> createState() => _ReserveState();
}

class _ReserveState extends State<Reserve> {
  var now = DateTime.now();
  late int _month;
  late int _day;
  var _isChecked = List.filled(20, false);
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

  _ReserveState() {
    _month = now.month;
    _day = now.day;
  }

  @override
  Widget build(BuildContext context) {
    var _size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
          alignment: Alignment.topLeft,
          child: ListView(
            children: [
              Row(
                children: [
                  SizedBox(
                    width: _size.width * 0.05,
                  ),
                  DropdownButton(
                    items: [
                      for (int i = 1; i < 13; i++)
                        DropdownMenuItem(
                          value: i,
                          child: Text(i.toString()),
                        )
                    ],
                    value: _month,
                    onChanged: (int? value) {
                      setState(() {
                        _month = value!;
                      });
                    },
                  ),
                  Text("月"),
                  SizedBox(
                    width: _size.width * 0.05,
                  ),
                  DropdownButton(
                    items: [
                      for (int i = 1; i < 32; i++)
                        DropdownMenuItem(
                          value: i,
                          child: Text(i.toString()),
                        )
                    ],
                    value: _day,
                    onChanged: (int? value) {
                      setState(() {
                        _day = value!;
                      });
                    },
                  ),
                  Text("日"),
                ],
              ),
              for (var i = 0; i < 10; i++)
                CheckboxListTile(
                  title: Text("${i + 1}限（${class_time[i]}～）"),
                  value: _isChecked[i],
                  onChanged: (bool? value) {
                    setState(() {
                      _isChecked[i] = value!;
                    });
                  },
                  controlAffinity: ListTileControlAffinity.leading,
                )
            ],
          )),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.check),
        onPressed: () {
          showDialog(
              context: context,
              builder: (__) {
                return ReserveDialog(
                    month: _month, day: _day, isChecked: _isChecked);
              });
        },
      ),
    );
  }
}

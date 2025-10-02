import 'package:flutter/material.dart';
import 'package:postgres/postgres.dart';
import '../dialog/delete_dialog.dart';
import '../db/connection.dart';

class Check extends StatefulWidget {
  // 画面遷移元からのデータを受け取る変数
  @override
  State<Check> createState() => _CheckState();
}

class _CheckState extends State<Check> {
  List<List<dynamic>> results = [];
  late var _isChecked;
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

  _CheckState() {
    _loadData();
  }

  Future _loadData() async {
    var connection = createConnection();
    await connection.open();
    results = await connection
        .query("SELECT * FROM reserve_date order by month, day, id");
    await connection.close();
    if (mounted) {
      setState(() {
        _isChecked = List.filled(results.length, false);
      });
    }
  }

  Future _deleteData(int month, int day, int period) async {
    var connection = createConnection();
    await connection.open();
    await connection.query(
        "DELETE FROM reserve_date WHERE month = $month AND day = $day AND period = $period");
    await connection.close();
  }

  @override
  Widget build(BuildContext context) {
    var _size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        alignment: Alignment.topLeft,
        child: RefreshIndicator(
          onRefresh: () async {
            await _loadData();
          },
          child: ListView.builder(
            physics: AlwaysScrollableScrollPhysics(),
            itemCount: results.length,
            itemBuilder: (BuildContext context, int i) {
              return CheckboxListTile(
                title: Text(
                    "${results[i][1].toString().padLeft(2, ' ')}月${results[i][2].toString().padLeft(2, ' ')}日  ${results[i][3].toString().padLeft(2, ' ')}限（${class_time[results[i][3] - 1]}～）"),
                value: _isChecked[i],
                onChanged: (bool? value) {
                  setState(() {
                    _isChecked[i] = value!;
                  });
                },
                controlAffinity: ListTileControlAffinity.leading,
              );
            },
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.delete),
        onPressed: () {
          showDialog(
              context: context,
              builder: (__) {
                return DeleteDialog(isChecked: _isChecked, results: results);
              });
        },
      ),
    );
  }
}

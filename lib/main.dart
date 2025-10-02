import 'package:flutter/material.dart';
import 'pages/reserve.dart';
import 'pages/check.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({Key? key, required this.title}) : super(key: key);
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _screen = 0;
  final List<dynamic> _appTitle = ["Reserve", "Check & Delete"];
  // 表示する Widget の一覧
  static List<Widget> _pageList = [
    Reserve(),
    Check(),
  ];
  // ページ下部に並べるナビゲーションメニューの一覧
  List<BottomNavigationBarItem> myBottomNavBarItems() {
    return [
      BottomNavigationBarItem(
        icon: Icon(Icons.edit),
        label: "Reserve",
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.list),
        label: "Check & Delete",
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    var _size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        elevation: 0.0,
        title: Text(
          _appTitle[_screen],
          style: TextStyle(
            fontSize: _size.width * 0.07,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
      body: _pageList[_screen],
      bottomNavigationBar: BottomNavigationBar(
          // 現在のページインデックス
          currentIndex: _screen,
          // onTapでナビゲーションメニューがタップされた時の処理を定義
          onTap: (index) {
            setState(() {
              // ページインデックスを更新
              _screen = index;
            });
          },
          backgroundColor: Color(0xffebebf1),
          unselectedItemColor: Color(0xffaeaec6),
          selectedFontSize: 0,
          showSelectedLabels: false,
          iconSize: _size.width * 0.08,
          selectedItemColor: Color(0xff666690),
          // 定義済のナビゲーションメニューのアイテムリスト
          items: myBottomNavBarItems()),
    );
  }
}

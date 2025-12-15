import 'dart:math';

import 'package:flutter/material.dart';

class ChangeColorApp extends StatefulWidget {
  ChangeColorApp({super.key});

  @override
  State<ChangeColorApp> createState() => _ChangeColorAppState();
}

class _ChangeColorAppState extends State<ChangeColorApp> {
  Color bgColor = Colors.green;
  String bgColorName = "Xanh lá";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Ứng dụng đổi màu nền"),
        backgroundColor: Colors.purple,
      ),
      body: myBody(),
    );
  }

  List<Color> listColors = [
    Colors.red,
    Colors.green,
    Colors.blue,
    Colors.yellow,
    Colors.purple,
    Colors.orange,
    Colors.pink,
    Colors.brown,
  ];
  List<String> listColorNames = [
    "Đỏ",
    "Xanh lá",
    "Xanh dương",
    "Vàng",
    "Tím",
    "Cam",
    "Hồng",
    "Nâu",
  ];
  void _changeColor() {
    setState(() {
      var rand = Random();
      var i = rand.nextInt(listColors.length);
      bgColor = listColors[i];
      bgColorName = listColorNames[i];
    });
  }

  void _resetColor() {
    setState(() {
      bgColor = Colors.green;
      bgColorName = "Xanh lá";
    });
  }

  Widget myBody() {
    return Container(
      decoration: BoxDecoration(color: bgColor),
      child: Column(
        children: [
          Text("Màu nền hiện tại"),
          Text(bgColorName),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: _changeColor,
                child: const Text("Đổi màu"),
              ),
              ElevatedButton(
                onPressed: _resetColor,
                child: const Text("Đặt lại"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

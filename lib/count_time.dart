import 'dart:async';

import 'package:flutter/material.dart';

class ChangeTime extends StatefulWidget {
  const ChangeTime({super.key});

  @override
  State<ChangeTime> createState() => _ChangeTimeState();
}

class _ChangeTimeState extends State<ChangeTime> {
  TextEditingController _controller = TextEditingController();
  int giay = 0;
  Timer? _timer;

  @override
  Widget build(context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Bộ đếm thời gian"),
        backgroundColor: Colors.blue,
        titleTextStyle: TextStyle(color: Colors.white, fontSize: 20),
        centerTitle: true,
      ),
      body: count(),
    );
  }

  String _formatTime(int totalSeconds) {
    int minutes = totalSeconds ~/ 60;
    int seconds = totalSeconds % 60;

    String minuteStr = minutes.toString().padLeft(2, '0');
    String secondStr = seconds.toString().padLeft(2, '0');

    return '$minuteStr:$secondStr';
  }

  void _startTimer() {
    _timer?.cancel();

    int? inputSeconds = int.tryParse(_controller.text);

    if (inputSeconds != null && inputSeconds > 0) {
      setState(() {
        giay = inputSeconds;
      });

      _timer = Timer.periodic(Duration(seconds: 1), (timer) {
        if (giay > 0) {
          setState(() {
            giay--;
          });
        } else {
          timer.cancel();
        }
      });
    }
  }

  void _resetTimer() {
    _timer?.cancel();
    setState(() {
      giay = 0;
      _controller.clear();
    });
  }

  Widget count() {
    return Container(
      decoration: BoxDecoration(color: Colors.white),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("Nhập số giây cần đếm:"),
            SizedBox(height: 10),
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Nhập số giây',
              ),
            ),
            SizedBox(height: 20),
            Text(
              _formatTime(giay),
              style: TextStyle(
                fontSize: 72,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _startTimer,
                  child: Text("Bắt đầu"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                  ),
                ),
                SizedBox(height: 10),
                ElevatedButton(
                  onPressed: _resetTimer,
                  child: Text("Đặt lại"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

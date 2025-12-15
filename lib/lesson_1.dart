import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: myBody(),
    );
  }

  Widget myBody() {
    String data = "Okay";
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Center(
            child: Text(
          data,
          style: TextStyle(
              color: Color.fromARGB(255, 44, 187, 231), fontSize: 100),
        )),
        Icon(
          Icons.ac_unit_rounded,
          color: Color.fromARGB(255, 19, 196, 240),
          size: 200.0,
        ),
        Icon(
          Icons.adb_sharp,
          color: Color.fromARGB(255, 14, 240, 108),
          size: 200.0,
        ),
        Center(
          child: Text("Man na so ban ga wo yo,",
              style: TextStyle(
                  color: Color.fromARGB(255, 122, 129, 19), fontSize: 50)),
        )
      ],
    );
  }
}

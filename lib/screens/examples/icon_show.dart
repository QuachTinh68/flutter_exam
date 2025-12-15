import 'package:flutter/material.dart';

class IconShow extends StatelessWidget {
  const IconShow({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Icon Show'),
      ),
      body: const Center(
        child: Icon(
          Icons.star,
          size: 100,
          color: Colors.amber,
        ),
      ),
    );
  }
}


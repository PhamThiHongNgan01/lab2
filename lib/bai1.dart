import 'package:flutter/material.dart';

class LayoutApp extends StatelessWidget {
  const LayoutApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bài 1: Layout Widgets')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('I\'m in a Coloum and Centered. The below is a row.'),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              for (var color in [Colors.red, Colors.green, Colors.blue])
                Container(width: 100, height: 100, color: color), // Container
            ],
          ), // Row
          const SizedBox(height: 20),
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 300,
                height: 200,
                color: Colors.yellow,
              ), // Container
              const Text(
                'Stacked on Yellow Box',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ), // Text
            ],
          ), // Stack
        ],
      ), // Column
    );
  }
}

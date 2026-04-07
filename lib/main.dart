import 'package:flutter/material.dart';

// Import các file bài tập
import 'bai1.dart';
import 'bai2.dart';
import 'bai3.dart';
import 'bai4.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab 2 - Practice',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomeMenu(),
      // Khai báo route cho Bài 3 (Navigation) để nó hoạt động đúng như tài liệu
      routes: {'/second': (context) => const SecondScreen()},
    );
  }
}

class HomeMenu extends StatelessWidget {
  const HomeMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lab 2: Menu Chính')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const LayoutApp()),
                );
              },
              child: const Text('Bài 1: Layout Widgets'),
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ResponsiveHomePage(),
                  ),
                );
              },
              child: const Text('Bài 2: Responsive Layout'),
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const Bai3HomeScreen(),
                  ),
                );
              },
              child: const Text('Bài 3: Navigation'),
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const RegisterPage()),
                );
              },
              child: const Text('Bài 4: Form Application'),
            ),
          ],
        ),
      ),
    );
  }
}

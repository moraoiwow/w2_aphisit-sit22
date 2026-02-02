import 'package:flutter/material.dart';
import 'rectangle_page.dart';
import 'metretofoot.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Menu App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const MyHomePage(),
        // แก้ไขชื่อ Class ให้ตรงกับไฟล์ rectangle_page.dart
        '/rectangle_page': (context) => const RectanglePage(),
        // แก้ไขชื่อ Class ให้ตรงกับไฟล์ metretofoot.dart
        '/metretofoot': (context) => const MeterToFoot(),
      },
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  Widget _buildButton(BuildContext context, {required String text, required String routeName, required Color color}) {
    return ElevatedButton(
      onPressed: () => Navigator.pushNamed(context, routeName),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
        textStyle: const TextStyle(fontSize: 18),
      ),
      child: Text(text),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("หน้าหลักเมนู"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildButton(
              context,
              text: "คำนวณพื้นที่สี่เหลี่ยม",
              routeName: '/rectangle_page',
              color: Colors.blue,
            ),
            const SizedBox(height: 20),
            _buildButton(
              context,
              text: "แปลงหน่วย: เมตร → ฟุต",
              routeName: '/metretofoot',
              color: Colors.purple,
            ),
          ],
        ),
      ),
    );
  }
}
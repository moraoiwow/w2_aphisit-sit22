import 'package:flutter/material.dart';

// เปลี่ยนชื่อ Class ให้เป็นมาตรฐาน
class RectanglePage extends StatefulWidget {
  const RectanglePage({super.key});

  @override
  State<RectanglePage> createState() => _RectanglePageState();
}

class _RectanglePageState extends State<RectanglePage> {
  int _width = 0;
  int _length = 0;
  int _area = 0;

  final TextEditingController _widthCtrl = TextEditingController();
  final TextEditingController _lengthCtrl = TextEditingController();

  void _calculateArea() {
    _width = int.tryParse(_widthCtrl.text) ?? 0;
    _length = int.tryParse(_lengthCtrl.text) ?? 0;

    setState(() {
      _area = _width * _length;
    });
  }

  @override
  Widget build(BuildContext context) {
    final InputDecoration inputStyle = InputDecoration(
      filled: true,
      fillColor: Colors.blue[50],
      border: const OutlineInputBorder(),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text("คำนวณพื้นที่สี่เหลี่ยม"),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white, // เพิ่มสีข้อความให้ชัดเจน
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              "กว้าง $_width ม. ยาว $_length ม. มีพื้นที่คือ $_area ตร.ม.",
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.indigo),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),

            TextField(
              controller: _widthCtrl,
              keyboardType: TextInputType.number,
              decoration: inputStyle.copyWith(
                label: const Text("ความกว้าง"),
                hintText: "ใส่ความกว้าง (เป็นตัวเลข)",
              ),
            ),
            const SizedBox(height: 20),

            TextField(
              controller: _lengthCtrl,
              keyboardType: TextInputType.number,
              decoration: inputStyle.copyWith(
                label: const Text("ความยาว"),
                hintText: "ใส่ความยาว (เป็นตัวเลข)",
              ),
            ),
            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: _calculateArea,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15),
                textStyle: const TextStyle(fontSize: 18),
              ),
              child: const Text("คำนวณ"),
            )
          ],
        ),
      ),
    );
  }
}
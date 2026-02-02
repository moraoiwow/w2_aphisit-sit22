import 'package:flutter/material.dart';

// เปลี่ยนชื่อ Class ให้เป็นมาตรฐาน
class MeterToFoot extends StatefulWidget {
  const MeterToFoot({super.key});

  @override
  State<MeterToFoot> createState() => _MeterToFootState();
}

class _MeterToFootState extends State<MeterToFoot> {
  final _meterController = TextEditingController();
  double _feet = 0;

  void _convertToFeet() {
    double? meters = double.tryParse(_meterController.text);
    if (meters != null) {
      setState(() {
        _feet = meters * 3.28084;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("เมตร เป็น ฟุต"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _meterController,
              decoration: const InputDecoration(
                labelText: "ระบุจำนวนเมตร",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _convertToFeet,
              child: const Text("แปลงค่า"),
            ),
            const SizedBox(height: 20),
            Text(
              "ผลลัพธ์: ${_feet.toStringAsFixed(2)} ฟุต",
              style: const TextStyle(fontSize: 24, color: Colors.purple, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
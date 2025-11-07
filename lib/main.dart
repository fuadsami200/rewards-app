import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() => runApp(MyApp());

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String result = "اضغط لاختبار السيرفر";

  Future<void> testServer() async {
    final url = Uri.parse("https://YOUR_BACKEND.onrender.com/api/testdb");
    try {
      final res = await http.get(url);
      final data = json.decode(res.body);
      setState(() {
        result = data.toString();
      });
    } catch (e) {
      setState(() {
        result = "حدث خطأ: $e";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('تطبيق المكافآت')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(result),
              ElevatedButton(
                onPressed: testServer,
                child: Text("اختبار الاتصال"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('เข้าสู่ระบบ')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const TextField(decoration: InputDecoration(labelText: 'ชื่อผู้ใช้')),
              const SizedBox(height: 10),
              const TextField(
                obscureText: true,
                decoration: InputDecoration(labelText: 'รหัสผ่าน'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  // นำทางไปยังหน้าเลือกสินค้า
                  Navigator.of(context).pushReplacementNamed('/products');
                },
                child: const Text('เข้าสู่ระบบ'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
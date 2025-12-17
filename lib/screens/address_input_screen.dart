import 'package:flutter/material.dart';
import '../dummy_data.dart';
// หากต้องการ type hints ให้ import models/cart_item.dart ในไฟล์ที่จำเป็นเท่านั้น

class AddressInputScreen extends StatefulWidget {
  
  const AddressInputScreen({super.key});

  @override
  State<AddressInputScreen> createState() => _AddressInputScreenState();
}

class _AddressInputScreenState extends State<AddressInputScreen> {
  final _formKey = GlobalKey<FormState>();
  String _addressLine1 = '';
  String _city = '';
  String _postalCode = '';

  void _submitAddress() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      
      final address = '$_addressLine1, $_city, รหัสไปรษณีย์: $_postalCode';

      Navigator.of(context).pushNamed(
        '/checkout',
        arguments: {
          'cartItems': dummyCartItems, // <--- ใช้งานได้แล้วเพราะ import มา
          'address': address,
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ใส่ที่อยู่จัดส่ง')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: <Widget>[
              TextFormField(
                decoration: const InputDecoration(labelText: 'บ้านเลขที่/ถนน'),
                onSaved: (value) => _addressLine1 = value!,
                validator: (value) => value!.isEmpty ? 'กรุณากรอกที่อยู่' : null,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'แขวง/ตำบล/อำเภอ/จังหวัด'),
                onSaved: (value) => _city = value!,
                validator: (value) => value!.isEmpty ? 'กรุณากรอกจังหวัด' : null,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'รหัสไปรษณีย์'),
                keyboardType: TextInputType.number,
                onSaved: (value) => _postalCode = value!,
                validator: (value) => value!.isEmpty || value.length != 5 ? 'กรุณากรอกรหัสไปรษณีย์ให้ถูกต้อง' : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _submitAddress,
                child: const Text('บันทึกและดำเนินการต่อ'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
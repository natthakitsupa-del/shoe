import 'package:flutter/material.dart';
import '../models/cart_item.dart'; // ใช้ CartItem model

class CheckoutScreen extends StatelessWidget {
  final List<CartItem> cartItems;
  final String address;

  const CheckoutScreen({
    super.key,
    required this.cartItems,
    required this.address,
  });

  double _calculateTotal(List<CartItem> items) {
    return items.fold(0.0, (sum, item) => sum + item.totalPrice);
  }

  @override
  Widget build(BuildContext context) {
    final total = _calculateTotal(cartItems);

    return Scaffold(
      appBar: AppBar(title: const Text('สรุปคำสั่งซื้อ')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const Text('ที่อยู่จัดส่ง', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Card(
                child: ListTile(
                  title: Text(address),
                  trailing: TextButton(onPressed: () => Navigator.pop(context), child: const Text('แก้ไข')),
                ),
              ),
              const SizedBox(height: 20),
              const Text('รายการสินค้า', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ...cartItems.map((item) => ListTile(
                title: Text('${item.shoe.name} (${item.size})'),
                subtitle: Text('จำนวน: ${item.quantity}'),
                trailing: Text('\$${item.totalPrice.toStringAsFixed(2)}'),
              )).toList(),
              const Divider(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('ยอดรวมสุทธิ:', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  Text('\$${total.toStringAsFixed(2)}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.red)),
                ],
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // *** Logic การสั่งซื้อจริงและการชำระเงิน ***
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('สำเร็จ!'),
                        content: const Text('คำสั่งซื้อของคุณได้รับการยืนยันแล้ว'),
                        actions: <Widget>[
                          TextButton(
                            onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst), // กลับไปหน้าแรก
                            child: const Text('กลับหน้าหลัก'),
                          ),
                        ],
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 18),
                  ),
                  child: const Text('ยืนยันและชำระเงิน', style: TextStyle(fontSize: 20)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
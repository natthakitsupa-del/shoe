import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import '../dummy_data.dart';

// ใช้ `CartItem` และ `dummyCartItems` จาก shared models/data



// **************************************************
// 1. แก้ไข: เปลี่ยนจาก StatelessWidget เป็น StatefulWidget
// **************************************************
class CartScreen extends StatefulWidget { 
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

// **************************************************
// 2. State Class: ที่เก็บฟังก์ชัน setState และ build()
// **************************************************
class _CartScreenState extends State<CartScreen> { 
  
  double _calculateTotal(List<CartItem> items) {
    return items.fold(0.0, (sum, item) => sum + item.totalPrice);
  }

  void _removeItem(CartItem itemToRemove) {
    // ใช้ setState เพื่ออัปเดต UI เมื่อมีการเปลี่ยนแปลงข้อมูล
    setState(() {
      dummyCartItems.remove(itemToRemove);
      
      // แสดง Snackbar เพื่อยืนยันการลบ
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${itemToRemove.shoe.name} ถูกลบออกจากตะกร้าแล้ว'),
          duration: const Duration(seconds: 2),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final total = _calculateTotal(dummyCartItems);

    return Scaffold(
      appBar: AppBar(title: const Text('ตะกร้าสินค้า')),
      body: Column(
        children: <Widget>[
          Expanded(
            child: dummyCartItems.isEmpty
                ? const Center(child: Text('ไม่มีสินค้าในตะกร้า'))
                : ListView.builder(
                    itemCount: dummyCartItems.length,
                    itemBuilder: (context, index) {
                      final item = dummyCartItems[index];
                      return ListTile(
                        leading: const Icon(Icons.shopping_bag), 
                        title: Text('${item.shoe.name} (${item.size})'),
                        subtitle: Text('จำนวน: ${item.quantity} x \$${item.shoe.price.toStringAsFixed(2)}'),
                        
                        // 3. เพิ่มปุ่มลบสินค้า (IconButton)
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _removeItem(item), // ผูกกับฟังก์ชันลบ
                        ),
                      );
                    },
                  ),
          ),
          // ... ส่วนสรุปราคา ...
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                const Divider(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('รวมทั้งหมด:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    Text('\$${total.toStringAsFixed(2)}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.red)),
                  ],
                ),
                const SizedBox(height: 15),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: dummyCartItems.isNotEmpty ? () {
                      // Note: ควรเปลี่ยนไปใช้ MaterialPageRoute เพื่อส่ง dummyCartItems ไปยังหน้า address
                      Navigator.of(context).pushNamed('/address'); 
                    } : null,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                    child: const Text('ดำเนินการต่อ (ใส่ที่อยู่)', style: TextStyle(fontSize: 18)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
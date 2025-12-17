import 'package:flutter/material.dart';
import '../models/shoe.dart';
import '../dummy_data.dart';
import '../models/cart_item.dart';

class ProductDetailScreen extends StatefulWidget {
  final Shoe shoe;
  const ProductDetailScreen({super.key, required this.shoe});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  String? _selectedSize;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.shoe.name)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // 
            Center(child: Text('Large Image of ${widget.shoe.name}')), // Placeholder
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(widget.shoe.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 5),
                  Text(widget.shoe.brand, style: const TextStyle(fontSize: 18, color: Colors.grey)),
                  const SizedBox(height: 10),
                  Text('\$${widget.shoe.price.toStringAsFixed(2)}', style: const TextStyle(fontSize: 22, color: Colors.red, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 15),
                  Text(widget.shoe.description),
                  const SizedBox(height: 20),
                  const Text('เลือกขนาด:', style: TextStyle(fontWeight: FontWeight.bold)),
                  Wrap(
                    spacing: 8.0,
                    children: widget.shoe.availableSizes.map((size) {
                      return ChoiceChip(
                        label: Text(size),
                        selected: _selectedSize == size,
                        onSelected: (selected) {
                          setState(() {
                            _selectedSize = selected ? size : null;
                          });
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 30),
                  Center(
                    child: ElevatedButton(
                      onPressed: _selectedSize != null
                          ? () {
                              // เพิ่มสินค้าลงตะกร้า: ถ้ามีรายการเดิมที่มี shoe.id และ size เดียวกัน ให้เพิ่ม quantity
                              final index = dummyCartItems.indexWhere((c) => c.shoe.id == widget.shoe.id && c.size == _selectedSize);
                              if (index >= 0) {
                                final existing = dummyCartItems[index];
                                dummyCartItems[index] = CartItem(shoe: existing.shoe, size: existing.size, quantity: existing.quantity + 1);
                              } else {
                                dummyCartItems.add(CartItem(shoe: widget.shoe, size: _selectedSize!, quantity: 1));
                              }

                              // ซ่อน SnackBar เก่า (ถ้ามี) แล้วแสดง SnackBar ใหม่ที่หายเองเร็วๆ และจะซ่อนก่อนนำทาง
                              ScaffoldMessenger.of(context).hideCurrentSnackBar();
                              final snack = SnackBar(
                                content: Text('${widget.shoe.name} ขนาด $_selectedSize ถูกเพิ่มลงในตะกร้า (รวม ${dummyCartItems.length} รายการ)'),
                                duration: const Duration(seconds: 2),
                                behavior: SnackBarBehavior.floating,
                                action: SnackBarAction(
                                  label: 'ไปที่ตะกร้า',
                                  onPressed: () {
                                    // ซ่อน SnackBar ก่อนนำทาง
                                    ScaffoldMessenger.of(context).hideCurrentSnackBar();
                                    Navigator.of(context).pushNamed('/cart');
                                  },
                                ),
                              );
                              ScaffoldMessenger.of(context).showSnackBar(snack);

                              // Debug log
                              // ignore: avoid_print
                              print('Cart now has ${dummyCartItems.length} items: ${dummyCartItems.map((c) => c.shoe.name + "(" + c.size + ") x" + c.quantity.toString()).toList()}');
                            }
                          : null, // ปิดปุ่มถ้ายังไม่เลือกขนาด
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                      ),
                      child: const Text('เพิ่มลงตะกร้า', style: TextStyle(fontSize: 18)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
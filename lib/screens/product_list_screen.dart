import 'package:flutter/material.dart';
import '../models/shoe.dart';

// ข้อมูลจำลองที่อัปเดต URL รูปภาพจริง
final List<Shoe> dummyShoes = [
  Shoe(
    id: '1',
    name: 'GT Cut 2',
    brand: 'Nike',
    price: 3500.0,
    imageUrl: 'https://d2cva83hdk3bwc.cloudfront.net/nike-air-zoom-gt-cut-2-ep-hyper-pink-1.jpg',
    description: 'รองเท้าบาสเก็ตบอลประสิทธิภาพสูง...',
    availableSizes: ['US 8', 'US 9', 'US 10'],
  ),
  Shoe(
    id: '2',
    name: 'Curry 12',
    brand: 'Under Armour',
    price: 4100.0,
    imageUrl: 'https://down-th.img.susercontent.com/file/th-11134207-7r992-m01s3nttl2hk1a',
    description: 'รองเท้าที่เบาและยึดเกาะดีเยี่ยม...',
    availableSizes: ['US 9', 'US 10', 'US 11'],
  ),
  Shoe(
    id: '3',
    name: 'Kai 2',
    brand: 'Anta',
    price: 3900.0,
    imageUrl: 'https://image.goat.com/transform/v1/attachments/product_template_additional_pictures/images/110/723/628/original/1622284_01.jpg.jpeg?action=crop&width=750',
    description: 'รองเท้าที่ใส่สบายพื้นนุ่ม',
    availableSizes: ['US 9', 'US 10', 'US 11'],
  ),
  Shoe(
    id: '4',
    name: 'Way Of Wade 11',
    brand: 'Lining',
    price: 4090.0,
    imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS0-HDBswVo7a7tbtdh--ZTDcDKA4c6Q2ZneQ&s',
    description: 'รองเท้าที่เบาและยึดเกาะดีเยี่ยม...',
    availableSizes: ['US 9', 'US 10', 'US 11'],
  ),
  Shoe(
    id: '5',
    name: 'Kai 2 Speed',
    brand: 'Anta',
    price: 4100.0,
    imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTJ3qW4vf37UoCJy0QEf87bQOwpJsQf6VaioQ&s',
    description: 'รองเท้าที่เบาและยึดเกาะดีเยี่ยม...',
    availableSizes: ['US 9', 'US 10', 'US 11'],
  ),
  Shoe(
    id: '6',
    name: 'LeBron 22',
    brand: 'Nike',
    price: 3750.0,
    imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRNgPlonxrF6qtwXWLqsFkwcRI2Cl8f_O2cYQ&s',
    description: 'รองเท้าที่เบาและยึดเกาะดีเยี่ยม...',
    availableSizes: ['US 9', 'US 10', 'US 11'],
  ),
  Shoe(
    id: '7',
    name: 'Harden Vol 8',
    brand: 'Adidas',
    price: 2850.0,
    imageUrl: 'https://d2cva83hdk3bwc.cloudfront.net/adidas-harden-vol-8-purple-burst-core-black-silver-metallic-1.jpg',
    description: 'รองเท้าที่เบาและยึดเกาะดีเยี่ยม...',
    availableSizes: ['US 9', 'US 10', 'US 11'],
  ),
  Shoe(
    id: '8',
    name: 'Kobe 8 Protro',
    brand: 'Nike',
    price: 4090.0,
    imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSX8RpelN40bx-DpxnxIgyWtVpXTTzEQZYWcQ&s',
    description: 'รองเท้าที่เบาและยึดเกาะดีเยี่ยม...',
    availableSizes: ['US 9', 'US 10', 'US 11'],
  ),
];
class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('เลือกรองเท้าบาส'),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              // ถ้ามี SnackBar ให้ซ่อนก่อนนำทางไปที่ตะกร้า
              ScaffoldMessenger.of(context).hideCurrentSnackBar();
              Navigator.of(context).pushNamed('/cart');
            },
          ),
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(10.0),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.7,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemCount: dummyShoes.length,
        itemBuilder: (context, index) {
          final shoe = dummyShoes[index];
          return Card(
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            child: InkWell(
              onTap: () {
                Navigator.of(context).pushNamed(
                  '/product_detail',
                  arguments: {'shoe': shoe},
                );
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  // ส่วนแสดงรูปภาพที่แก้ไขแล้ว
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
                      ),
                      child: ClipRRect(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
                        child: Image.network(
                          shoe.imageUrl,
                          fit: BoxFit.cover,
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return const Center(child: CircularProgressIndicator());
                          },
                          errorBuilder: (context, error, stackTrace) => const Center(
                            child: Icon(Icons.broken_image, size: 50, color: Colors.grey),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          shoe.name, 
                          style: const TextStyle(fontWeight: FontWeight.bold),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(shoe.brand, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                        const SizedBox(height: 4),
                        Text(
                          '฿${shoe.price.toStringAsFixed(2)}', 
                          style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
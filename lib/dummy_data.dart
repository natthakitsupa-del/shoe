// lib/dummy_data.dart

// ต้องมั่นใจว่ามีการ import model ที่เกี่ยวข้อง
import 'models/shoe.dart'; // Shoe model
import 'models/cart_item.dart'; // CartItem model

// ข้อมูลจำลองรองเท้า (ถ้าเดิมอยู่ใน product_list_screen)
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

// ข้อมูลจำลองในตะกร้า (ตัวที่คุณต้องการแก้ไข)
List<CartItem> dummyCartItems = [
  CartItem(shoe: dummyShoes[0], size: 'US 9', quantity: 1),
  CartItem(shoe: dummyShoes[1], size: 'US 10', quantity: 2),
];
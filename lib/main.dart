import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/product_list_screen.dart';
import 'screens/product_detail_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/address_input_screen.dart';
import 'screens/checkout_screen.dart';

void main() {
  runApp(const BasketballShoeApp());
}

class BasketballShoeApp extends StatelessWidget {
  const BasketballShoeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Basketball Shoes Shop',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      initialRoute: '/login', // ตั้งให้เริ่มที่หน้า Login
      routes: {
        '/login': (context) => const LoginScreen(),
        '/products': (context) => const ProductListScreen(),
        // ไม่กำหนด route สำหรับ detail/cart เพราะจะใช้การส่งข้อมูลผ่าน arguments หรือ state
      },
      // onGenerateRoute ใช้สำหรับ route ที่มีการส่ง argument เช่น ProductDetailScreen
      onGenerateRoute: (settings) {
        if (settings.name == '/product_detail') {
          final args = settings.arguments as Map<String, dynamic>;
          return MaterialPageRoute(
            builder: (context) {
              return ProductDetailScreen(shoe: args['shoe']);
            },
          );
        }
        if (settings.name == '/cart') {
          return MaterialPageRoute(
            builder: (context) => CartScreen(),
          );
        }
        if (settings.name == '/address') {
          return MaterialPageRoute(
            builder: (context) => const AddressInputScreen(),
          );
        }
        if (settings.name == '/checkout') {
          final args = settings.arguments as Map<String, dynamic>;
          return MaterialPageRoute(
            builder: (context) => CheckoutScreen(
              cartItems: args['cartItems'],
              address: args['address'],
            ),
          );
        }
        return null;
      },
    );
  }
}
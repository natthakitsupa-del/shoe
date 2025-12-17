class Shoe {
  final String id;
  final String name;
  final String brand;
  final double price;
  final String imageUrl;
  final String description;
  final List<String> availableSizes;

  // แก้ไข: นำ 'required String id' ที่ซ้ำซ้อนออก 
  // และใช้ { } ครอบพารามิเตอร์ทั้งหมดเพื่อใช้เป็น Named Arguments
  Shoe({
    required this.id,
    required this.name,
    required this.brand,
    required this.price,
    required this.imageUrl,
    required this.description,
    required this.availableSizes,
  });
}
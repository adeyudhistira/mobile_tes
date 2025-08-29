
class Product {
  final int id;
  final String nama;
  final String image;
  final double harga;

  Product({
    required this.id,
    required this.nama,
    required this.image,
    required this.harga,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      nama: json['nama'],
      image: json['image'],
      harga: json['harga'].toDouble(),
    );
  }
}
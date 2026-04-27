class Product {
  String? id;
  String name;
  String category;
  String size;
  double price;
  bool isActive;

  Product({
    this.id,
    required this.name,
    required this.category,
    required this.size,
    required this.price,
    this.isActive = true, // Por defecto un producto nuevo está activo
  });

  // Mapeo desde Firebase hacia la App
  factory Product.fromMap(Map<String, dynamic> data, String documentId) {
    return Product(
      id: documentId,
      name: data['nombre'] ?? '',
      category: data['categoria'] ?? '',
      size: data['tamaño'] ?? '',
      price: (data['precio'] ?? 0.0).toDouble(),
      isActive: data['disponibilidad'] ?? true,
    );
  }

  // Mapeo desde la App hacia Firebase
  Map<String, dynamic> toMap() {
    return {
      'nombre': name,
      'categoria': category,
      'tamaño': size,
      'precio': price,
      'disponibilidad': isActive,
    };
  }
}

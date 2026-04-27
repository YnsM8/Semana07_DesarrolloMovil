class Supplier {
  String? id;
  String companyName; // Razón Social
  String ruc;
  String address;
  String contact;
  String email;
  String category;

  Supplier({
    this.id,
    required this.companyName,
    required this.ruc,
    required this.address,
    required this.contact,
    required this.email,
    required this.category,
  });

  factory Supplier.fromMap(Map<String, dynamic> data, String documentId) {
    return Supplier(
      id: documentId,
      companyName: data['razonSocial'] ?? '',
      ruc: data['ruc'] ?? '',
      address: data['direccion'] ?? '',
      contact: data['contacto'] ?? '',
      email: data['correo'] ?? '',
      category: data['categoria'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'razonSocial': companyName,
      'ruc': ruc,
      'direccion': address,
      'contacto': contact,
      'correo': email,
      'categoria': category,
    };
  }
}

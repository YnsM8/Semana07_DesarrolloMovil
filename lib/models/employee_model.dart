import 'package:cloud_firestore/cloud_firestore.dart';

class Employee {
  String? id;
  String fullName;
  String dni;
  String area;
  String position;
  DateTime entryDate;
  bool isActive;

  Employee({
    this.id,
    required this.fullName,
    required this.dni,
    required this.area,
    required this.position,
    required this.entryDate,
    this.isActive = true,
  });

  factory Employee.fromMap(Map<String, dynamic> data, String documentId) {
    return Employee(
      id: documentId,
      fullName: data['nombreCompleto'] ?? '',
      dni: data['dni'] ?? '',
      area: data['area'] ?? '',
      position: data['cargo'] ?? '',
      // Convertimos el Timestamp de Firebase a DateTime de Dart
      entryDate: (data['fechaIngreso'] as Timestamp).toDate(),
      isActive: data['estado'] ?? true,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'nombreCompleto': fullName,
      'dni': dni,
      'area': area,
      'cargo': position,
      // Convertimos el DateTime de Dart a Timestamp para Firebase
      'fechaIngreso': Timestamp.fromDate(entryDate),
      'estado': isActive,
    };
  }
}

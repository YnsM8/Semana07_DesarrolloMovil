import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product_model.dart';
import '../models/employee_model.dart';
import '../models/supplier_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // --- MÓDULO: PRODUCTOS ---

  // CREATE: Agregar un nuevo producto
  Future<void> addProduct(Product product) {
    return _db.collection('productos').add(product.toMap());
  }

  // READ: Leer productos en tiempo real (Stream)
  Stream<List<Product>> getProducts() {
    return _db
        .collection('productos')
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs
                  .map((doc) => Product.fromMap(doc.data(), doc.id))
                  .toList(),
        );
  }

  // UPDATE: Actualizar un producto existente
  Future<void> updateProduct(Product product) {
    return _db.collection('productos').doc(product.id).update(product.toMap());
  }

  // DELETE: Eliminar un producto
  Future<void> deleteProduct(String id) {
    return _db.collection('productos').doc(id).delete();
  }

  // --- MÓDULO: PERSONAL ---

  Future<void> addEmployee(Employee employee) {
    return _db.collection('personal').add(employee.toMap());
  }

  Stream<List<Employee>> getEmployees() {
    return _db
        .collection('personal')
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs
                  .map((doc) => Employee.fromMap(doc.data(), doc.id))
                  .toList(),
        );
  }

  Future<void> updateEmployee(Employee employee) {
    return _db.collection('personal').doc(employee.id).update(employee.toMap());
  }

  Future<void> deleteEmployee(String id) {
    return _db.collection('personal').doc(id).delete();
  }

  // --- MÓDULO: PROVEEDORES ---

  Future<void> addSupplier(Supplier supplier) {
    return _db.collection('proveedores').add(supplier.toMap());
  }

  Stream<List<Supplier>> getSuppliers() {
    return _db
        .collection('proveedores')
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs
                  .map((doc) => Supplier.fromMap(doc.data(), doc.id))
                  .toList(),
        );
  }

  Future<void> updateSupplier(Supplier supplier) {
    return _db
        .collection('proveedores')
        .doc(supplier.id)
        .update(supplier.toMap());
  }

  Future<void> deleteSupplier(String id) {
    return _db.collection('proveedores').doc(id).delete();
  }
}

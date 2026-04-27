import 'package:flutter/material.dart';
import '../../main.dart'; // <-- Importamos la variable global themeNotifier
import '../../services/firestore_service.dart';
import '../../models/product_model.dart';
import '../../models/employee_model.dart';
import '../../models/supplier_model.dart';

class DashboardScreen extends StatelessWidget {
  final FirestoreService _firestoreService = FirestoreService();

  DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Resumen Aroma Andino',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Theme.of(context).colorScheme.primary,
        actions: [
          // Botón mágico para cambiar el tema
          ValueListenableBuilder<ThemeMode>(
            valueListenable: themeNotifier,
            builder: (_, ThemeMode currentMode, __) {
              final isDark = currentMode == ThemeMode.dark;
              return IconButton(
                icon: Icon(
                  isDark ? Icons.light_mode : Icons.dark_mode,
                  color: Colors.white,
                ),
                tooltip: 'Alternar tema',
                onPressed: () {
                  // Cambiamos el valor y la app entera reacciona automáticamente
                  themeNotifier.value =
                      isDark ? ThemeMode.light : ThemeMode.dark;
                },
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Panel de Control',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            StreamBuilder<List<Product>>(
              stream: _firestoreService.getProducts(),
              builder:
                  (context, snapshot) => _buildStatCard(
                    context,
                    'Productos en Carta',
                    snapshot.hasData ? snapshot.data!.length.toString() : '...',
                    Icons.coffee,
                    Colors.brown,
                  ),
            ),
            const SizedBox(height: 10),
            StreamBuilder<List<Employee>>(
              stream: _firestoreService.getEmployees(),
              builder:
                  (context, snapshot) => _buildStatCard(
                    context,
                    'Personal Registrado',
                    snapshot.hasData ? snapshot.data!.length.toString() : '...',
                    Icons.people,
                    Colors.blue,
                  ),
            ),
            const SizedBox(height: 10),
            StreamBuilder<List<Supplier>>(
              stream: _firestoreService.getSuppliers(),
              builder:
                  (context, snapshot) => _buildStatCard(
                    context,
                    'Proveedores Activos',
                    snapshot.hasData ? snapshot.data!.length.toString() : '...',
                    Icons.local_shipping,
                    Colors.orange,
                  ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(
    BuildContext context,
    String title,
    String count,
    IconData icon,
    Color color,
  ) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Row(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: color.withOpacity(0.2),
              child: Icon(icon, size: 30, color: color),
            ),
            const SizedBox(width: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontSize: 16, color: Colors.grey),
                ),
                Text(
                  count,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

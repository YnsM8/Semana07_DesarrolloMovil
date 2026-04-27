import 'package:flutter/material.dart';
import '../products/product_list_screen.dart';
import '../personnel/employee_list_screen.dart';
import '../suppliers/supplier_list_screen.dart';
import 'dashboard_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  // Esta variable controla qué pestaña está activa (0 = Carta, 1 = Personal, 2 = Proveedores)
  int _selectedIndex = 0;

  // Lista de las pantallas que se mostrarán
  final List<Widget> _screens = [
    DashboardScreen(),
    const ProductListScreen(),
    EmployeeListScreen(),
    SupplierListScreen(),
  ];

  // Función que se ejecuta al tocar un ícono del menú
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Muestra la pantalla correspondiente al índice seleccionado
      body: _screens[_selectedIndex],

      // La barra de navegación inferior
      bottomNavigationBar: BottomNavigationBar(
        type:
            BottomNavigationBarType
                .fixed, // Necesario cuando son más de 3 items
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.coffee), label: 'Carta'),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Personal'),
          BottomNavigationBarItem(
            icon: Icon(Icons.local_shipping),
            label: 'Proveedores',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Theme.of(context).colorScheme.primary,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
      ),
    );
  }
}

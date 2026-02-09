import 'package:flutter/material.dart';
import '../../home/home_screen.dart';
import '../../help/help_screen.dart';
import '../../profile/profile_screen.dart';
import 'bottom_nav.dart';

/// Scaffold principal que contiene la estructura base de la app
/// y gestiona la navegación entre las secciones principales.
class AppScaffold extends StatefulWidget {
  const AppScaffold({super.key});

  @override
  State<AppScaffold> createState() => _AppScaffoldState();
}

class _AppScaffoldState extends State<AppScaffold> {
  int _selectedIndex = 0;

  // Lista de pantallas lazy-loaded o estáticas.
  // Usamos 'final' para inmutabilidad de la lista en sí.
  final List<Widget> _screens = const [
    HomeScreen(),
    HelpScreen(),
    ProfileScreen(),
  ];

  /// Método para actualizar el índice seleccionado.
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // IndexedStack preserva el estado de cada pantalla (no las reconstruye desde cero)
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: CustomBottomNav(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}
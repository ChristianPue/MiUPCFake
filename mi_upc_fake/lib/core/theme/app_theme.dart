import 'package:flutter/material.dart';

/// Clase responsable de definir los estilos y colores de la aplicación.
/// Sigue el principio de Responsabilidad Única (SRP).
class AppTheme {
  // Colores privados para encapsulación
  static const Color _primaryColor = Color(0xFFD32F2F); // Un rojo estilo "UPC"
  static const Color _secondaryColor = Color(0xFF1976D2);
  static const Color _backgroundColor = Color(0xFFF5F5F5);

  /// Retorna el [ThemeData] global para la aplicación.
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: _primaryColor,
        secondary: _secondaryColor,
        surface: _backgroundColor,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: _primaryColor,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        selectedItemColor: _primaryColor,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
      ),
      // Definición centralizada de estilos de texto
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
    );
  }
}
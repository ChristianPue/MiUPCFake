import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'core/navigation/app_router.dart';
import 'core/navigation/app_routes.dart';

void main() {
  runApp(const MiUpcFakeApp());
}

class MiUpcFakeApp extends StatelessWidget {
  const MiUpcFakeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mi UPC Fake',
      debugShowCheckedModeBanner: false, // Oculta la etiqueta "Debug"
      
      // Aplicación del tema centralizado
      theme: AppTheme.lightTheme,
      
      // Configuración de rutas
      initialRoute: AppRoutes.root,
      onGenerateRoute: AppRouter.generateRoute,
    );
  }
}
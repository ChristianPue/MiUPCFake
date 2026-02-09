import 'package:flutter/material.dart';
import 'app_routes.dart';
import '../../ui/shared/widgets/app_scaffold.dart';

/// Clase encargada de la lógica de enrutamiento.
class AppRouter {
  /// Genera las rutas basado en la configuración.
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.root:
        return MaterialPageRoute(builder: (_) => const AppScaffold());
      
      // Aquí se pueden agregar más rutas que no sean parte del BottomNav
      // (ej: Detalles de un curso, Login, etc.)
      
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}

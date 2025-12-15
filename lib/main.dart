import 'package:flutter/material.dart';
import 'core/app_routes.dart';
import 'core/app_theme.dart';
import 'screens/clients_screen.dart';
import 'screens/client_form_screen.dart';

void main() {
  runApp(const ClientsApp());
}

class ClientsApp extends StatelessWidget {
  const ClientsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: AppRoutes.home,
      routes: {
        AppRoutes.home: (_) => const ClientsScreen(),
        AppRoutes.form: (_) => const ClientFormScreen(),
      },
    );
  }
}

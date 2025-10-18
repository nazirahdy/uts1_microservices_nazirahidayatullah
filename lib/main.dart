import 'package:flutter/material.dart';
import 'package:uts1_microservices_nazira/ui/list_klinik.dart';

// Import semua page
import 'ui/page_login.dart';
import 'ui/page_register.dart';
import 'ui/page_add_klinik.dart';
import 'ui/page_edit_klinik.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Klinik SehatSelalu',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      initialRoute: '/login', // halaman awal adalah login
      routes: {
        '/login': (context) => const LoginPage(),
        '/register': (context) => const RegisterPage(),
        '/listklinik': (context) => const ListKlinikPage(),
        '/addklinik': (context) => const PageAddKlinik(),
        // EditKlinikPage membutuhkan argument KlinikData
      },
    );
  }
}

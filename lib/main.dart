import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/categories_screen.dart';
import 'screens/tab_bar.dart';
import 'screens/vegetables_screen.dart';
import 'screens/item_screen.dart';
import 'screens/checkout_screen.dart';
import 'screens/payment_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fresh Delivery',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.white),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/customTabBar': (context) => const CustomBottomNavigationBar(),
        '/vegetables': (context) => const VegetablesScreen(),
        '/item': (context) => const ItemScreen(),
        '/checkout': (context) => const CheckoutScreen(),
        '/payment': (context) => const PaymentScreen(),
      },
    );
  }
}

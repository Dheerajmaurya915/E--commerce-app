import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:testproj/screens/cart/cart_provider.dart';
import 'package:testproj/screens/dashboard/location_provider.dart';
import 'package:testproj/screens/login/auth_provider.dart';
import 'package:testproj/screens/login/login_screen.dart';
import 'package:testproj/screens/product/product_provider.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => LocationProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => ProductProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => CartProvider(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'test proj',
        theme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: Colors.teal,
        ),
        home: const LoginScreen(),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ar_app/providers/favourites_provider.dart';
import 'package:ar_app/screens/demo.dart';
import 'package:provider/provider.dart';
import 'providers/cart_provider.dart';
import 'screens/home_screen.dart';
import 'utils/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Set preferred orientations
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => FavoritesProvider()),
      ],
      child: MaterialApp(
        title: 'IKEA AR Store',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const DemoPage(),
      ),
    );
  }
}
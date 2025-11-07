import 'package:e_shopping/controller/provider/e_shop_provider.dart';
import 'package:e_shopping/view/e_shop.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

main()
{
  runApp(Eshop());
}


class Eshop extends StatelessWidget {
  const Eshop ({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider( 
      providers: [
        ChangeNotifierProvider(create: (context)=> EShopProvider())
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          fontFamily: "Montserrat",
  primaryColor: const Color(0xFF1E3A8A),
  scaffoldBackgroundColor: Color(0xFFE0E7FF), 
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFF3B82F6),
    secondary: const Color(0xFF06B6D4),
  ),
  appBarTheme:  AppBarTheme(
    
    backgroundColor: Color(0xFF1E3A8A),
    foregroundColor: Colors.white,
    elevation: 0,
    titleTextStyle: TextStyle(
      fontFamily: "Montserrat",
      color: Colors.white,
      fontSize: 20,
      fontWeight: FontWeight.bold,
    ),
  ),
  textTheme: const TextTheme(
    bodyLarge: TextStyle(color: Color(0xFF0F172A)),
    bodyMedium: TextStyle(color: Color(0xFF64748B)),
  ),
),

        home: EShop(),
      ));
  }
}
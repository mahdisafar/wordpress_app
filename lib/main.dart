import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart' show dotenv;
import 'package:provider/provider.dart';
import 'package:wordpress_app/api/auth_services.dart';
import 'package:wordpress_app/api/product_services.dart';
import 'package:wordpress_app/api/payment_services.dart';
import 'package:wordpress_app/db/session_manager.dart';
import 'package:wordpress_app/providers/catalogprovider.dart';
import 'package:wordpress_app/providers/paymentprovider.dart';
import 'package:wordpress_app/providers/shopprovider.dart';

import 'ui/home/homepage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: "assets/.env");
  await SessionManager().loadUserFromStorage();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
            create: (context) => Shopprovider(
                productServices: ProductServices(),
                authservice: Auhtservices())),
        ChangeNotifierProvider(
            create: (context) =>
                Catalogprovider(productServices: ProductServices())),
        ChangeNotifierProvider(
            create: (context) => Paymentprovider(
                zarinpal: PaymentServices(),
                productServices: ProductServices()))
      ],
      child: MaterialApp(
          debugShowCheckedModeBanner: false,
          home: //Homepage(),
              Homepage()),
    );
  }
}

import 'package:flutter/material.dart';
import 'pages/product_list_page.dart';
import 'providers/product_list_provider.dart';
import 'package:provider/provider.dart';

import 'services/products_service.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        Provider(create: (context) => ProductsService()),
        ChangeNotifierProvider(
          create: (context) => ProductListProvider(
            productsService: context.read<ProductsService>(),
          ),
        ),
      ],
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Product List',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const ProductListPage(),
    );
  }
}

import 'package:flutter/material.dart';

import 'models/product.dart';
import 'screens/home_screen.dart';
import 'screens/product_detail_screen.dart';
import 'screens/favorites_screen.dart';

void main() {
  runApp(const TechStoreApp());
}

class TechStoreApp extends StatefulWidget {
  const TechStoreApp({super.key});

  @override
  State<TechStoreApp> createState() => _TechStoreAppState();
}

class _TechStoreAppState extends State<TechStoreApp> {
  // Sepetteki ürünler
  final List<Product> cartItems = [];

  // Favori ürünler
  final List<Product> favoriteItems = [];

  // Sepete ürün ekleme
  void addToCart(Product product) {
    setState(() {
      cartItems.add(product);
    });
  }

  // Sepetten ürün çıkarma
  void removeFromCart(Product product) {
    setState(() {
      cartItems.remove(product);
    });
  }

  // Favoriye ekle / favoriden çıkar
  void toggleFavorite(Product product) {
    setState(() {
      final bool alreadyFavorite = favoriteItems.any(
        (item) => item.id == product.id,
      );

      if (alreadyFavorite) {
        favoriteItems.removeWhere(
          (item) => item.id == product.id,
        );
      } else {
        favoriteItems.add(product);
      }
    });
  }

  // Ürün favorilerde mi?
  bool isFavorite(Product product) {
    return favoriteItems.any(
      (item) => item.id == product.id,
    );
  }

  // Favoriler ekranını açmak için hazır fonksiyon
  void openFavorites(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) {
          return FavoritesScreen(
            favoriteItems: favoriteItems,
            onRemoveFromFavorites: toggleFavorite,
            onProductTap: (product) {
              Navigator.of(context).pushNamed(
                '/product-detail',
                arguments: product,
              );
            },
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TechStore',

      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2563EB),
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F7FB),
      ),

      home: HomeScreen(
  cartItems: cartItems,
  onAddToCart: addToCart,
  onRemoveFromCart: removeFromCart,
  favoriteItems: favoriteItems,
  onToggleFavorite: toggleFavorite,
  isFavorite: isFavorite,
),

      onGenerateRoute: (settings) {
        if (settings.name == '/product-detail') {
          final product = settings.arguments as Product;

          return MaterialPageRoute(
            builder: (context) {
              return ProductDetailScreen(
                product: product,
                onAddToCart: addToCart,
              );
            },
          );
        }

        return null;
      },
    );
  }
}
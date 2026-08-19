import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/product.dart';

class ProductService {
  // JSON'dan okunan ürünler burada tutulacak.
  static List<Product> products = [];

  // assets/data/products.json dosyasını okur.
  static Future<List<Product>> loadProducts() async {
    final String jsonString = await rootBundle.loadString(
      'assets/data/products.json',
    );

    final List<dynamic> jsonData = jsonDecode(jsonString);

    products = jsonData
        .map(
          (item) => Product.fromJson(
            item as Map<String, dynamic>,
          ),
        )
        .toList();

    return products;
  }

  // Türkçe karakterleri arama için normalize eder.
  static String _normalize(String text) {
    return text
        .trim()
        .toLowerCase()
        .replaceAll('ı', 'i')
        .replaceAll('İ', 'i')
        .replaceAll('ş', 's')
        .replaceAll('ğ', 'g')
        .replaceAll('ü', 'u')
        .replaceAll('ö', 'o')
        .replaceAll('ç', 'c');
  }

  // Ürün veya kategori içerisindeki kelimelerin
  // aranan ifadeyle başlayıp başlamadığını kontrol eder.
  static bool _wordStartsWith(
    String text,
    String query,
  ) {
    final words = _normalize(text)
        .split(RegExp(r'\s+'))
        .where(
          (word) => word.isNotEmpty,
        );

    return words.any(
      (word) => word.startsWith(query),
    );
  }

  // Arama ve filtreleme işlemi.
  static List<Product> searchProducts(String query) {
    final String searchText = _normalize(query);

    if (searchText.isEmpty) {
      return products;
    }

    return products.where(
      (product) {
        return _wordStartsWith(
              product.name,
              searchText,
            ) ||
            _wordStartsWith(
              product.category,
              searchText,
            );
      },
    ).toList();
  }
}
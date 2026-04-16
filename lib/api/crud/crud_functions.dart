import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:untitled/base_url.dart';
import 'package:shared_preferences/shared_preferences.dart';





Future<void> createItem(String category, double price, String productName, int stock) async{
  try {
    // 1. Get the instance of SharedPreferences
    final prefs = await SharedPreferences.getInstance();

    final String? token = prefs.getString("token");

    if (token == null) {
      if (kDebugMode) {
        print("No token found. User might need to log in.");
      }
      return;
    }

    final response = await http.post(
      Uri.parse("$baseUrl/api/products"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: jsonEncode({
        "category": category,
        "price": price,
        "product_name": productName,
        "stock": stock
      }),
    );

    if (response.statusCode == 201) {
      if (kDebugMode) {
        print("Product Created: ${response.body}");
      }
    } else {
      if (kDebugMode) {
        print("Server Error: ${response.statusCode}");
      }
    }
  } catch (e) {
    if (kDebugMode) {
      print("Connection Error: $e");
    }
  }
}


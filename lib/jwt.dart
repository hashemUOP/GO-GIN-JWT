import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled/base_url.dart';

import 'crud.dart';

class Jwt extends StatefulWidget {
  const Jwt({super.key});

  @override
  State<Jwt> createState() => _JwtState();
}

class _JwtState extends State<Jwt> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  String result = "";

  // ping server
  Future<void> ping() async {
    try {
      final response = await http.get(Uri.parse("$baseUrl/ping"));

      if (response.statusCode == 200) {
        setState(() {
          result = response.body;
        });
      } else {
        setState(() {
          result = "Error: ${response.statusCode}";
        });
      }
    } catch (e) {
      setState(() {
        result = "Request failed: $e";
      });
    }
    if (kDebugMode) {
      print("result: $result");
    }
  }


  // 🔐 LOGIN FUNCTION
  Future<void> login() async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/login"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "username": emailController.text,
          "password": passwordController.text,
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString("token", data["token"]);

        setState(() {
          result = "✅ Login success";
        });
      } else {
        setState(() {
          result = "❌ Login failed";
        });
      }
    } catch (e) {
      setState(() {
        result = "⚠️ Error: $e";
      });
    }
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const Crud()),
    );
  }

  // 🔐 PROTECTED REQUEST
  Future<void> getProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("token");

    if (token == null) {
      setState(() {
        result = "⚠️ No token found";
      });
      return;
    }

    final response = await http.get(
      Uri.parse("$baseUrl/api/profile"),
      headers: {
        "Authorization": "Bearer $token",
      },
    );

    setState(() {
      result = response.body;
    });
    if (kDebugMode) {
      print("token: $token");
    }
  }

  // 🚪 LOGOUT
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("token");

    setState(() {
      result = "🚪 Logged out";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("JWT Auth")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              "JWT Login",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            // Email Field
            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            // Password Field
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Password",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            Text("correct credits: username: admin password: 1234"),

            const SizedBox(height: 20),

            // LOGIN BUTTON
            ElevatedButton(
              onPressed: () {
                if (kDebugMode) {
                  print("Email: ${emailController.text}");
                  print("Password: ${passwordController.text}");
                }
                login();
              },
              child: const Text("Login"),
            ),

            const SizedBox(height: 10),

            // PROTECTED BUTTON
            ElevatedButton(
              onPressed: getProfile,
              child: const Text("Check authentication"),
            ),

            const SizedBox(height: 10),

            // LOGOUT BUTTON
            ElevatedButton(
              onPressed: logout,
              child: const Text("Logout"),
            ),

            const SizedBox(height: 20),

            // RESULT TEXT
            Text(
              result,
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
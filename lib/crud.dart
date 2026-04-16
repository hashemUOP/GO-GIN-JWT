import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:untitled/api/crud/crud_functions.dart';

class Crud extends StatefulWidget {
  const Crud({super.key});

  @override
  State<Crud> createState() => _CrudState();
}

class _CrudState extends State<Crud> {
  // POST product
  final TextEditingController nameController = TextEditingController();
  final TextEditingController categoryController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController stockController = TextEditingController();

  // GET product
  final TextEditingController idController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    categoryController.dispose();
    priceController.dispose();
    stockController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // POST product
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text("Add a product :"),

              TextField(
                controller: nameController,
                decoration: InputDecoration(labelText: "Product Name"),
              ),

              TextField(
                controller: categoryController,
                decoration: InputDecoration(labelText: "Category"),
              ),

              TextField(
                controller: priceController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: "Price"),
              ),

              TextField(
                controller: stockController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: "Stock"),
              ),

              SizedBox(height: 16),

              ElevatedButton(
                onPressed: () async {
                  await createItem(
                    categoryController.text,
                    double.parse(priceController.text),
                    nameController.text,
                    int.parse(stockController.text),
                  );
                  if (kDebugMode) {
                    print("Product Name: ${nameController.text}");
                    print("Category: ${categoryController.text}");
                    print("Price: ${priceController.text}");
                    print("Stock: ${stockController.text}");
                  }
                },
                child: Text("POST"),
              ),
            ],
          ),

          // GET products
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text("GET a product details :"),
              TextField(
                controller: idController,
                decoration: InputDecoration(labelText: "Product id"),
              ),
              SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  if (kDebugMode) {
                    print("Product Name: ${nameController.text}");
                  }
                },
                child: Text("GET"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

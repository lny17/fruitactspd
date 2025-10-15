import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp();

  final List<Map<String, dynamic>> fruits = [
    {'name': 'Apple', 'price': 25},
    {'name': 'Banana', 'price': 10},
    {'name': 'Mango', 'price': 30},
    {'name': 'Orange', 'price': 20},
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Fruit Shop')),
        body: ListView.builder(
          itemCount: fruits.length,
          itemBuilder: (context, index) {
            final fruit = fruits[index];
            return Card(
              margin: const EdgeInsets.all(8),
              child: ListTile(
                leading: const Icon(Icons.local_grocery_store, color: Colors.green),
                title: Text(fruit['name']),
                subtitle: Text('₱${fruit['price']}'),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('You selected ${fruit['name']} - ₱${fruit['price']}'),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                },
                trailing: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${fruit['name']} added to your cart!'),
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Add to Cart'),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

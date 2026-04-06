import 'package:flutter/material.dart';
import 'package:ubit_student_hub/Custom%20Widgets/porduct_card.dart';

class MarketplaceScreen extends StatefulWidget {
  const MarketplaceScreen({super.key});

  @override
  State<MarketplaceScreen> createState() => _MarketplaceScreenState();
}

class _MarketplaceScreenState extends State<MarketplaceScreen> {
  int selectedIndex = 0;
  List<Map<String, String>> get products => [
    {
      "image": "assets/images/Book.png",
      "title": "Data Structures",
      "subtitle": "Computer Science",
      "price": "\$45",
    },
    {
      "image": "assets/images/Laptop.png",
      "title": "Mac Laptop",
      "subtitle": "Core i5, 8GB RAM",
      "price": "\$320",
    },
    {
      "image": "assets/images/Calculator.png",
      "title": "Scientific Calculator",
      "subtitle": "Casio fx-991ES",
      "price": "\$18",
    },
    {
      "image": "assets/images/Headphones.png",
      "title": "Wireless Headphones",
      "subtitle": "Sony WH-CH520",
      "price": "\$55",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🏷 Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Student Marketplace",
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w600,
                  color: Colors.teal,
                ),
              ),
              const Text(
                "428 items",
                style: TextStyle(fontSize: 15, color: Colors.grey),
              ),
            ],
          ),

          const SizedBox(height: 5),

          const Text(
            "Find items shared by fellow students",
            style: TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 15),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Wrap(
                spacing: 10,
                children: List.generate(3, (index) {
                  final categories = ["All", "Textbooks", "Laptops"];

                  final isSelected = selectedIndex == index;

                  return ChoiceChip(
                    label: Text(categories[index]),
                    selected: isSelected,
                    selectedColor: Colors.teal[200],
                    backgroundColor: Colors.grey[200],
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.teal[900] : Colors.grey[700],
                      fontWeight: FontWeight.w500,
                    ),
                    onSelected: (value) {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                  );
                }),
              ),
            ],
          ),

          const SizedBox(height: 15),

          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.only(top: 10),
              itemCount: products.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.72,
              ),
              itemBuilder: (context, index) {
                final product = products[index];

                return ProductCard(
                  image: product['image']!,
                  title: product['title']!,
                  subtitle: product['subtitle']!,
                  price: product['price']!,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:test_delete/models/product.dart';
import 'package:test_delete/pages/screens/Components/bottomnavbar_widget.dart';
import 'package:test_delete/pages/screens/Components/custom_fab.dart';
import 'package:test_delete/pages/screens/Main_Page.dart';
import 'package:test_delete/pages/screens/detail_screen.dart';
import 'package:test_delete/pages/screens/product_card.dart';

class ClothPage extends StatefulWidget {
  const ClothPage({super.key});

  @override
  State<ClothPage> createState() => _ClothPageState();
}

class _ClothPageState extends State<ClothPage> {
  // Dummy product list
  final List<Product> _products = [
    Product(
      id: '1',
      name: 'Baby Onesie',
      description: 'Super soft cotton onesie for daily wear.',
      price: 12.50,
      rating: 4.8,
      imageUrl: 'lib/assets/images/cloth.png',
    ),
    Product(
      id: '2',
      name: 'Cute Romper',
      description: 'Stylish and comfy romper for your little one.',
      price: 18.00,
      rating: 4.6,
      imageUrl: 'lib/assets/images/cloth1.png',
    ),
    Product(
      id: '3',
      name: 'Baby Frock',
      description: 'Beautiful colorful frock for special occasions.',
      price: 22.00,
      rating: 4.7,
      imageUrl: 'lib/assets/images/cloth2.png',
    ),
    Product(
      id: '4',
      name: 'Cotton Jumpsuit',
      description: 'Cozy and breathable cotton jumpsuit.',
      price: 25.00,
      rating: 4.5,
      imageUrl: 'lib/assets/images/cloth3.png',
    ),
    Product(
      id: '5',
      name: 'Winter Jacket',
      description: 'Warm and cute winter jacket for baby.',
      price: 30.00,
      rating: 4.9,
      imageUrl: 'lib/assets/images/cloth4.png',
    ),
    Product(
      id: '6',
      name: 'Summer Set',
      description: 'Casual tee and shorts set for sunny days.',
      price: 15.00,
      rating: 4.4,
      imageUrl: 'lib/assets/images/cloth5.png',
    ),
    Product(
      id: '7',
      name: 'Sleepwear Pajamas',
      description: 'Comfortable pajamas for peaceful sleep.',
      price: 14.00,
      rating: 4.7,
      imageUrl: 'lib/assets/images/cloth6.png',
    ),
    Product(
      id: '8',
      name: 'Knit Sweater',
      description: 'Soft wool knit sweater for cool weather.',
      price: 28.00,
      rating: 4.8,
      imageUrl: 'lib/assets/images/cloth7.png',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Center(
          child: Text(
            'Child Cloths',
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
        ),
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.black,
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const MainPageScreen(),
              ),
            );
          },
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 18.0),
            child: Row(
              children: [
                Icon(Icons.shopping_basket_outlined, color: Colors.black),
              ],
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(top: 20.0, left: 13, bottom: 20.0),
          child: Wrap(
            spacing: 10,
            runSpacing: 10,
            children: _products.map((product) {
              return SizedBox(
                width: MediaQuery.of(context).size.width * 0.45,
                child: ProductCard(
                  product: product,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailPage(product: product),
                      ),
                    );
                  },
                ),
              );
            }).toList(),
          ),
        ),
      ),
      bottomNavigationBar: const BottomNavBar(
        currentIndex: 0, // Adjust according to your bottom nav index
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: const CustomFAB(),
    );
  }
}



import 'package:flutter/material.dart';
import 'package:shopping_app/pages/register_page.dart';
import 'package:shopping_app/widgets/category_card.dart';
import 'package:shopping_app/widgets/product_card.dart';


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 50),
            Row(
              children: [
                SizedBox(width: 16),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      filled: true,
                      fillColor: Colors.white70,
                      prefixIcon: const Icon(Icons.search, color: Colors.pink),
                      hintText: "Find Your Product",
                      hintStyle: const TextStyle(
                        color: Colors.pink,
                        fontSize: 16,
                      ),
                  ),
                  
                  ),
                ),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 12),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.notifications, color: Colors.pink),
                ),
              ],
            ),
            Container(
              margin: const EdgeInsets.symmetric(vertical: 20),
              decoration: BoxDecoration(
                color: Colors.yellow[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Image.asset("assets/freed.png", height: 110, width: 380),
            ),
            Row(
              children: [
                CategoryChip(label: "All"),
                CategoryChip(label: "Category"),
                CategoryChip(label: "Top"),
                CategoryChip(label: "Recommended"),
              ],
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ProductCard(
                    title: "T-Shirt",
                    price: "\$300",
                    rating: 55,
                    image: "assets/image1.jpg",
                  ),
                  ProductCard(
                    title: "Jacket",
                    price: "\$100",
                    rating: 666,
                    image: "assets/image2.jpg",
                  ),
                  ProductCard(
                    title: "Child Jacket",
                    price: "\$600",
                    rating: 323,
                    image: "assets/image3.jpg",
                  ),
                ],
              ),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: const Padding(
                padding: EdgeInsets.all(16.0),
                child: Text(
                  "Newest Products",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                children: [
                  Row(
                    children: const [
                      ProductCard(
                        title: "T-Shirt",
                        price: "\$300",
                        rating: 55,
                        image: "assets/image1.jpg",
                      ),
                      ProductCard(
                        title: "Jacket",
                        price: "\$100",
                        rating: 666,
                        image: "assets/image2.jpg",
                      ),
                    ],
                  ),
                  Row(
                    children: const [
                      ProductCard(
                        title: "Child Jacket",
                        price: "\$600",
                        rating: 323,
                        image: "assets/image3.jpg",
                      ),
                      ProductCard(
                        title: "Hooded",
                        price: "\$700",
                        rating: 88,
                        image: "assets/image4.jpg",
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          if (index == 4) {
            // 👈 assuming 4th icon is User
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) {
                var registerPage = RegisterPage();
                return registerPage;
              }),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.qr_code_scanner), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: ""),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "",
          ), // User icon
        ],
      ),
    );
  }
}

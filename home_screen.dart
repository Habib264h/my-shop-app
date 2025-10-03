import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'category_screen.dart';
import 'cart_screen.dart';
import 'orders_screen.dart';
import 'complaints_screen.dart';

class HomeScreen extends StatelessWidget {
  final List<String> sliderImages = [
    "https://via.placeholder.com/800x300?text=عرض+خاص+1",
    "https://via.placeholder.com/800x300?text=عرض+خاص+2",
    "https://via.placeholder.com/800x300?text=عرض+خاص+3",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("متجري"),
        actions: [
          IconButton(
            icon: Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => CartScreen()));
            },
          ),
          IconButton(
            icon: Icon(Icons.support_agent),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => ComplaintsScreen()));
            },
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(child: Text("القائمة")),
            ListTile(
              title: Text("الطلبات"),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => OrdersScreen()));
              },
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            CarouselSlider(
              options: CarouselOptions(
                height: 200,
                autoPlay: true,
                enlargeCenterPage: true,
              ),
              items: sliderImages.map((img) {
                return Builder(
                  builder: (BuildContext context) {
                    return Image.network(img, fit: BoxFit.cover, width: double.infinity);
                  },
                );
              }).toList(),
            ),
            SizedBox(height: 20),
            // الأقسام
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  ElevatedButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => CategoryScreen(category: 'clothes')));
                      },
                      child: Text('ملابس')),
                  ElevatedButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => CategoryScreen(category: 'accessories')));
                      },
                      child: Text('إكسسوارات')),
                  ElevatedButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => CategoryScreen(category: 'electronics')));
                      },
                      child: Text('إلكترونيات')),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
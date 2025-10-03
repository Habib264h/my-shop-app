import 'package:flutter/material.dart';
import 'product_screen.dart';

class CategoryScreen extends StatelessWidget {
  final String category;
  CategoryScreen({required this.category});

  // بيانات تجريبية
  final List<Map<String, String>> products = [
    {"name":"تيشيرت","category":"clothes","price":"15$","image":"https://via.placeholder.com/200?text=تيشيرت"},
    {"name":"فستان","category":"clothes","price":"25$","image":"https://via.placeholder.com/200?text=فستان"},
    {"name":"ساعة","category":"accessories","price":"50$","image":"https://via.placeholder.com/200?text=ساعة"},
    {"name":"نظارة","category":"accessories","price":"30$","image":"https://via.placeholder.com/200?text=نظارة"},
    {"name":"هاتف","category":"electronics","price":"300$","image":"https://via.placeholder.com/200?text=هاتف"},
    {"name":"سماعات","category":"electronics","price":"80$","image":"https://via.placeholder.com/200?text=سماعات"},
  ];

  @override
  Widget build(BuildContext context) {
    List<Map<String,String>> filtered = products.where((p) => p['category'] == category).toList();
    return Scaffold(
      appBar: AppBar(title: Text(category)),
      body: GridView.builder(
        padding: EdgeInsets.all(10),
        itemCount: filtered.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, childAspectRatio: 0.7, crossAxisSpacing: 10, mainAxisSpacing: 10
        ),
        itemBuilder: (context,index){
          var p = filtered[index];
          return GestureDetector(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (_) => ProductScreen(product: p)));
            },
            child: Card(
              child: Column(
                children: [
                  Image.network(p['image']!, height:100, fit:BoxFit.cover),
                  SizedBox(height:5),
                  Text(p['name']!),
                  Text(p['price']!),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
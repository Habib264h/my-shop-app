import 'package:flutter/material.dart';
import 'cart_screen.dart';

class ProductScreen extends StatelessWidget {
  final Map<String,String> product;
  ProductScreen({required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product['name']!)),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          children: [
            Image.network(product['image']!, height:200),
            SizedBox(height:10),
            Text(product['name']!, style: TextStyle(fontSize:20)),
            Text(product['price']!, style: TextStyle(fontSize:18,color:Colors.grey)),
            SizedBox(height:20),
            ElevatedButton(
              onPressed: (){
                CartScreen.cart.add(product); // إضافة للسلة
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('تمت إضافة المنتج للسلة')));
              },
              child: Text("إضافة للسلة"),
            )
          ],
        ),
      ),
    );
  }
}
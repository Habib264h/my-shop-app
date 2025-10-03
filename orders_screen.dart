import 'package:flutter/material.dart';

class OrdersScreen extends StatelessWidget {
  final List<Map<String,String>> orders = [
    {"id":"101","product":"تيشيرت","status":"قيد التجهيز"},
    {"id":"102","product":"هاتف","status":"تم الشحن"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("الطلبات")),
      body: ListView.builder(
        itemCount: orders.length,
        itemBuilder: (context,index){
          var o = orders[index];
          return ListTile(
            title: Text(o['product']!),
            subtitle: Text("الحالة: ${o['status']}"),
          );
        },
      ),
    );
  }
}
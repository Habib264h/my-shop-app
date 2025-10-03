import 'package:flutter/material.dart';
import 'checkout_screen.dart';

class CartScreen extends StatefulWidget {
  static List<Map<String,String>> cart = [];
  @override
  _CartScreenState createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    double total = 0;
    CartScreen.cart.forEach((p){
      total += double.tryParse(p['price']!.replaceAll('\$', '')) ?? 0;
    });

    return Scaffold(
      appBar: AppBar(title: Text("سلة المشتريات")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: CartScreen.cart.length,
              itemBuilder: (context,index){
                var p = CartScreen.cart[index];
                return ListTile(
                  title: Text(p['name']!),
                  trailing: Text(p['price']!),
                  leading: Image.network(p['image']!),
                  onLongPress: (){
                    setState(() {
                      CartScreen.cart.removeAt(index);
                    });
                  },
                );
              },
            ),
          ),
          Padding(
            padding: EdgeInsets.all(10),
            child: Column(
              children: [
                Text("الإجمالي: \$${total.toStringAsFixed(2)}"),
                SizedBox(height:10),
                ElevatedButton(
                  onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (_) => CheckoutScreen(total: total)));
                  },
                  child: Text("الدفع"),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
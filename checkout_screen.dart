import 'package:flutter/material.dart';
import 'cart_screen.dart';

class CheckoutScreen extends StatefulWidget {
  final double total;
  CheckoutScreen({required this.total});

  @override
  _CheckoutScreenState createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final TextEditingController couponController = TextEditingController();
  double deliveryFee = 0;
  double discount = 0;
  String paymentMethod = "الدفع عند الاستلام";
  String selectedZone = "عمان";

  final List<Map<String,dynamic>> zones = [
    {"name":"عمان","fee":2},
    {"name":"إربد","fee":3},
    {"name":"الزرقاء","fee":2.5},
    {"name":"الباقي","fee":5},
  ];

  final List<Map<String,dynamic>> coupons = [
    {"code":"DISCOUNT10","discount":10},
  ];

  @override
  Widget build(BuildContext context) {
    double totalWithDelivery = widget.total + deliveryFee - discount;
    return Scaffold(
      appBar: AppBar(title: Text("الدفع")),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          children: [
            DropdownButton<String>(
              value: selectedZone,
              onChanged: (value){
                setState(() {
                  selectedZone = value!;
                  deliveryFee = zones.firstWhere((z)=>z['name']==selectedZone)['fee'];
                });
              },
              items: zones.map((z){
                return DropdownMenuItem(
                  value: z['name'],
                  child: Text("${z['name']} - ${z['fee']}\$"),
                );
              }).toList(),
            ),
            TextField(
              controller: couponController,
              decoration: InputDecoration(labelText: "كود الخصم"),
            ),
            ElevatedButton(
              onPressed: (){
                var found = coupons.firstWhere(
                    (c)=>c['code']==couponController.text,
                    orElse: ()=>{"discount":0});
                setState(() {
                  discount = found['discount'];
                });
              },
              child: Text("تطبيق الكوبون"),
            ),
            SizedBox(height:20),
            Text("طريقة الدفع"),
            Row(
              children: [
                Radio<String>(
                  value: "الدفع عند الاستلام",
                  groupValue: paymentMethod,
                  onChanged: (value){setState(()=>paymentMethod=value!);},
                ),
                Text("الدفع عند الاستلام"),
                Radio<String>(
                  value: "الدفع أونلاين",
                  groupValue: paymentMethod,
                  onChanged: (value){setState(()=>paymentMethod=value!);},
                ),
                Text("الدفع أونلاين"),
              ],
            ),
            SizedBox(height:20),
            Text("الإجمالي مع التوصيل و الخصم: \$${totalWithDelivery.toStringAsFixed(2)}"),
            SizedBox(height:10),
            ElevatedButton(
              onPressed: (){
                // هنا يمكن حفظ الطلب في Firebase لاحقًا
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("تم تأكيد الطلب")));
                CartScreen.cart.clear();
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              child: Text("تأكيد الطلب"),
            )
          ],
        ),
      ),
    );
  }
}
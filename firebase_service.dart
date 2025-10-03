import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';

class FirebaseService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // تحميل المنتجات
  Stream<QuerySnapshot> getProductsByCategory(String category){
    return _db.collection('products').where('category', isEqualTo: category).snapshots();
  }

  // إضافة طلب
  Future<void> addOrder(Map<String,dynamic> orderData) async {
    await _db.collection('orders').add(orderData);
  }

  // تحميل الطلبات الخاصة بمستخدم
  Stream<QuerySnapshot> getOrders(String userId){
    return _db.collection('orders').where('userId', isEqualTo: userId).snapshots();
  }

  // تحميل الشكاوى
  Stream<QuerySnapshot> getComplaints(String userId){
    return _db.collection('complaints').where('userId', isEqualTo: userId).snapshots();
  }

  // إضافة رسالة شكوى
  Future<void> addComplaintMessage(String complaintId, Map<String,dynamic> message){
    return _db.collection('complaints').doc(complaintId).update({
      'messages': FieldValue.arrayUnion([message])
    });
  }

  // التحقق من كوبون
  Future<DocumentSnapshot> getCoupon(String code){
    return _db.collection('coupons').doc(code).get();
  }

  // تحميل نطاقات التوصيل
  Stream<QuerySnapshot> getDeliveryZones(){
    return _db.collection('deliveryZones').snapshots();
  }
}
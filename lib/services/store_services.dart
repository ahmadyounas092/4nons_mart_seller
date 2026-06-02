import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:sellerside_mart_app/firebase/firebase_constants.dart';

class StoreServices {
  static Stream<QuerySnapshot> getProfileData(String uid) {
    return firestore
        .collection(vendorsCollection)
        .where("id", isEqualTo: uid)
        .snapshots();
  }

  static Stream<QuerySnapshot> getMessages(String uid) {
    return firestore
        .collection(chatsCollection)
        .where("users.$uid", isEqualTo: uid)
        .snapshots();
  }

  static Stream<QuerySnapshot> getAllOrders(String uid) {
    return firestore
        .collection(ordersCollection)
        .where("vendors", arrayContains: uid)
        .snapshots();
  }

  static Stream<QuerySnapshot> getAllProducts(String uid) {
    return firestore
        .collection(productsCollection)
        .where("vendor_id", isEqualTo: uid)
        .snapshots();
  }

  //  for the total nomber of sales

  static Stream<int> getAllSales(String uid) {
    return firestore
        .collection(ordersCollection)
        .where("vendors", arrayContains: uid)
        .where("order_confirmed", isEqualTo: true)
        .snapshots()
        .map((snapshot) {
          final confirmedCount = snapshot.docs.length;

          // Optionally update another Firestore document (side effect)
          firestore.collection('sales').doc(uid).set({
            'vendor_id': uid,
            'total_sales': confirmedCount,
            'updated_at': FieldValue.serverTimestamp(),
          });

          return confirmedCount;
        });
  }

  static Stream<double> calculateAverageRating(String vendorId) async* {
    try {
      await for (var snapshot
          in firestore
              .collection(productsCollection)
              .where("vendor_id", isEqualTo: vendorId)
              .snapshots()) {
        double totalRating = 0.0;
        int productCount = 0;

        for (var doc in snapshot.docs) {
          final data = doc.data();

          if (data.containsKey('p_rating')) {
            final rating = double.tryParse(data['p_rating'].toString()) ?? 0.0;
            totalRating += rating;
            productCount++;
          }
        }

        double avg = 0.0;
        if (productCount > 0) {
          avg = totalRating / productCount;
          if (avg > 5.0) avg = 5.0;
        }

        yield avg;
      }
    } catch (e) {
      // print("Error in streamAverageRating: $e");
      yield 0.0;
    }
  }

  static getAllChats(docId) {
    return firestore
        .collection(chatsCollection)
        .doc(docId)
        .collection(messagesCollection)
        .orderBy('created_on', descending: false)
        .snapshots();
  }
}

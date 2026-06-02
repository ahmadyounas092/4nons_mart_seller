import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

FirebaseAuth auth = FirebaseAuth.instance;
FirebaseFirestore firestore = FirebaseFirestore.instance;
User? currentUser = auth.currentUser;

// Function to update current user reference
void updateCurrentUser() {
  currentUser = auth.currentUser;
}

// collections
const vendorsCollection = "vendors";
const shopCollection = "shop";
const productsCollection = "mart-products";
const chatsCollection = "chats";
const messagesCollection = "messages";
const ordersCollection = "orders";

import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final CollectionReference usersCollection =
      FirebaseFirestore.instance.collection('users');

  Future<void> saveUserData(String uid, String name, String email) async {
    try {
      await usersCollection.doc(uid).set({
        'name': name,
        'email': email,
        'createdAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw 'Failed to save user data: ${e.toString()}';
    }
  }

  Future<DocumentSnapshot> getUserData(String uid) async {
    try {
      // Forcing the fetch from the server to bypass "offline" cache issues
      return await usersCollection.doc(uid).get(const GetOptions(source: Source.server));
    } catch (e) {
      throw 'Failed to fetch user data: ${e.toString()}';
    }
  }
}

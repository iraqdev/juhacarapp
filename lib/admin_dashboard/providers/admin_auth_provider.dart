import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AdminAuthProvider extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  bool loading = false;
  String? error;
  User? user;

  bool get isLoggedIn => user != null;

  Future<bool> signIn(String email, String password) async {
    loading = true;
    error = null;
    notifyListeners();
    try {
      final cred = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final u = cred.user;
      if (u == null) {
        error = 'فشل تسجيل الدخول.';
        loading = false;
        notifyListeners();
        return false;
      }

      final adminDoc = await _db.collection('admins').doc(u.uid).get();
      if (!adminDoc.exists) {
        await _auth.signOut();
        error = 'هذا المستخدم ليس لديه صلاحية Admin.';
        loading = false;
        notifyListeners();
        return false;
      }
      user = u;
      loading = false;
      notifyListeners();
      return true;
    } catch (e) {
      error = 'بيانات الدخول غير صحيحة.';
      loading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
    user = null;
    notifyListeners();
  }
}

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:juhacar/constants/firebase_schema.dart';
import 'package:juhacar/model/socket/room_model.dart';
import 'package:flutter/material.dart';

class RoomService with ChangeNotifier {
  //late User userFrom;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future createRoom(String name,String token) async {
    try {
      final ref = _firestore.collection(FirebaseSchema.conversations).doc();
      await ref.set({
        'id': ref.id,
        'groupname': name,
        'uid': token,
        'createdAt': DateTime.now().toIso8601String(),
      }, SetOptions(merge: true));
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<List<Room>> getRooms(String token) async {
    try {
      final response = await _firestore.collection(FirebaseSchema.conversations).get();
      return response.docs.map((d) {
        final data = d.data();
        return Room(
          groupname: (data['groupname'] ?? '').toString(),
          uid: (data['uid'] ?? d.id).toString(),
        );
      }).toList();
    } catch (e) {
      return [];
    }
  }
}

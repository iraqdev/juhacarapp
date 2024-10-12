import 'dart:convert';

import 'package:juhacar/constants/environment.dart';
import 'package:juhacar/model/socket/room_model.dart';
import 'package:juhacar/model/socket/rooms_response.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class RoomService with ChangeNotifier {
  //late User userFrom;

  Future createRoom(String name,String token) async {
    //logeando = true;

    final request = {'groupname': name};

    final response = await http.post(Uri.parse('${Environment.apiUrl}/groups'),
        body: jsonEncode(request),
        headers: {
          'Content-Type': 'application/json',
          'x-auth-token': token,
        });
    //logeando = false;

    if (response.statusCode == 200) {
      return true;
    } else {
      return; // jsonDecode(response.body)['msg']
    }
  }

  Future<List<Room>> getRooms(String token) async {
    try {
      final response = await http
          .get(Uri.parse('${Environment.socketUrl}/api/groups'), headers: {
        'Content-Type': 'application/json',
        'x-auth-token': token ,
      });

      final data = roomsResponseFromJson(response.body);

      return data.rooms;
    } catch (e) {
      return [];
    }
  }
}

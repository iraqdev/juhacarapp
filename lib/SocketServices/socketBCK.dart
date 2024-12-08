// // import 'package:flutter_chat/global/environment.dart';
// // import 'package:flutter_chat/services/auth_service.dart';
// import 'dart:async';
//
// import 'package:juhacar/constants/environment.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/foundation.dart' show kIsWeb;
//
// import 'package:socket_io_client/socket_io_client.dart' as IO;
//
// enum ServerStatus { Online, Offline, Conecting }
//
// class SocketService with ChangeNotifier {
//
//   ServerStatus _serverStatus = ServerStatus.Conecting;
//   //late IO.Socket _socket;
//
//   ServerStatus get serverStatus => _serverStatus;
//
//   late IO.Socket socket;
//
//
//   // Add a StreamController
//   final _updateCoreController = StreamController<Map<String, dynamic>>.broadcast();
//
//   // Expose the stream
//   Stream<Map<String, dynamic>> get updateCoreStream => _updateCoreController.stream;
//
//
//   void connect(String room,String tokenn,String tokenFCM) async {
//     //check connection
//
//     // if (socket != null && socket!.connected) {
//     //   return; // Already connected, no need to reconnect
//     // }
//
//     //obtengo el token del storage
//     final token =   tokenn;
//
//     if (kIsWeb) {
//       print('Conectant al socket... token = ${token}');
//       print('Conectant al room... room = ${room}');
//       print('Conectant al room... tokenFCM = ${tokenFCM}');
//
//       socket = IO.io(Environment.socketUrl, <String, dynamic>{
//         'transports': ['polling'],
//         'autoConnect': false,
//         'forceNew': true,
//         'x-auth-token': token,
//         'room': room,
//         'tokenFCM':tokenFCM,
//         'extraHeaders': {
//           'x-auth-token': token,
//           'room': room,
//           'tokenFCM':tokenFCM,
//         }
//       });
//     } else {
//       print('Conectant al socket... token = ${token}');
//       print('Conectant al room... room = ${room}');
//       print('Conectant al room... tokenFCM = ${tokenFCM}');
//       // for No Web => run with ".setTransports"...
//       socket = IO.io(Environment.socketUrl, <String, dynamic>{
//         'transports': ['websocket'],
//         'autoConnect': false,
//         'forceNew': true,
//         // 'reconnectionAttempts': 5, // Try reconnecting 5 times
//         // 'reconnectionDelay': 2000, // Wait 2 seconds before reconnecting
//         // 'x-auth-token': token,
//         // 'room': room,
//         // 'tokenFCM':tokenFCM,
//         'extraHeaders': {
//           'x-auth-token': token,
//           'room': room,
//           'tokenFCM':tokenFCM,
//         }
//       });
//     }
//     if (_serverStatus == ServerStatus.Online ) {
//       print('Already connected, no need to reconnect');
//       return;
//     }
//     socket.connect();
//
//     // Connect to websocket
//     //socket.connect();
//     socket.onConnect((data) => {
//           print('Connected to socket server'),
//           _serverStatus = ServerStatus.Online,
//           notifyListeners(),
//         });
//
//     socket.onDisconnect((data) => {
//           print('Disconnected from socket server'),
//           _serverStatus = ServerStatus.Offline,
//            // socket.disconnect(),
//           notifyListeners(),
//         });
//
//     // Listen for the 'updateCoreForAll' event
//     socket.on('updateCoreForAll', (data) {
//       print('Received updateCoreForAll event: $data');
//       // Emit the data to the stream
//     try{
//       data['doc']['DateUpdate'] = data['DateUpdate'];
//
//     }catch(exp){
//       print(exp.toString());
//     }
//       _updateCoreController.add(data);
//     });
//
//     // _socket.on('connect', (_) {
//     //   print('Connected to socket server');
//     //   _serverStatus = ServerStatus.Online;
//     //   notifyListeners();
//     // });
//     // socket.on('disconnect', (_) {
//     //   print('Disconnected from socket server');
//     //   _serverStatus = ServerStatus.Offline;
//     //   socket.disconnect();
//     //   notifyListeners();
//     // });
//
//
//   }
//
//
//   void disconnect() {
//     socket.disconnect();
//     print('211222121 Disconnected socket...');
//   }
//
//   @override
//   void dispose() {
//     _updateCoreController.close();
//     socket.disconnect();
//     super.dispose();
//   }
// }

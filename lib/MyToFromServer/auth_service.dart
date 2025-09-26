import 'dart:convert';

import 'package:juhacar/SocketServices/socket.dart';
import 'package:juhacar/constants/error_handling.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/constants/utils.dart';
import 'package:juhacar/model/userapp.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  // sign up user
  Future<String> signUpUser({
    required BuildContext context,
    required String email,
    required String MobNum,
    required String password,
    required String name,
  }) async {
    String idR = '';
    try {
      print("hello 1");
      UserApp userApp = UserApp.fromMap(UserApp.staticToJsonID());
      // userApp = UserApp.fromMap(userApp.toJsonAddNew());
      userApp.MobileUser = MobNum;
      userApp.EmailUser = email;
      userApp.password = password;
      userApp.NameUser = name;
      userApp.role = 'user';

      print(userApp.toJson());
      http.Response res = await http.post(
        Uri.parse(signupRoute),
        body: jsonEncode(userApp.toJsonAddNew()),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );

      httpErrorHandle(
        response: res,
        context: context,
        onSuccess: () async {
          showSnackBar(
            context,
            'سياتي رمز التوثيق على الواتس الاب، يرجى استخدامه',
          );
          idR = jsonDecode(res.body)['id'];
        },
      );
      return idR;
    } catch (e) {
      print('catch');
      showSnackBar(context, e.toString());
      return idR;
    }
  }

  // myverifySignup
  Future<void> myverifySignup(
      {required BuildContext context,
      required String userId,
      required String uniqueString,
      required String tokencap}) async {
    try {
      // print(email);
      // print(password);
      http.Response res = await http.post(
        Uri.parse(myverifySignupRoute),
        body: jsonEncode({
          'userId': userId,
          'uniqueString': uniqueString
          // ,
          //   'tokencap':tokencap
        }),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );
      httpErrorHandle(
        response: res,
        context: context,
        onSuccess: () async {
          // if(res.statusCode==200){
          print(200);
          SharedPreferences prefs = await SharedPreferences.getInstance();

          UserApp userApp = UserApp.fromMap(json.decode(res.body)['user']);
          Provider.of<MyUsersApp_Provider>(context, listen: false).setUserApp(
              userApp, jsonDecode(res.body)['token']); //.setUser(res.body);
          await prefs.setString('x-auth-token', jsonDecode(res.body)['token']);
          String role = userApp.role!;

          Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false);
          // Navigator.of(context).push(MaterialPageRoute(builder: (context)=>  CompleteRegistrationPage()));
          // Navigator.of(context).push(MaterialPageRoute(builder: (context)=>  EditUserInfoPage()));
//EditUserInfoPage
        },
      );
    } catch (e) {
      showSnackBar(context, e.toString());
    }
  }

  // getDataFuture() async {
  //   MyUsersApp_Provider userProvider = Provider.of<MyUsersApp_Provider>(context, listen: false);
  //   GSpecialLocalDataProvider gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
  //   await gSpecialLocalDataProvider.getDataFuture(userProvider.userApp.token.toString());
  //   goToPage();
  //   //GSpecialLocalDataProvider
  // }
  //
  // goToPage(){
  //
  //   MyUsersApp_Provider userProvider = Provider.of<MyUsersApp_Provider>(context, listen: false);
  //   UserApp userApp =   userProvider.userApp;
  //   String role = userApp.role.toString();
  //   if (role == 'developer') {
  //     Navigator.of(context).pushNamedAndRemoveUntil('/homedeveloper', (route) => false);
  //   }
  //   else  if (role == 'FullAdmin') {
  //     Navigator.of(context).pushNamedAndRemoveUntil('/home', (route) => false);
  //   }
  //   else  if (role == 'store') {
  //     Navigator.of(context).pushNamedAndRemoveUntil('/home', (route) => false);
  //   }
  //   else  if (role == 'user') {
  //     Navigator.of(context).pushNamedAndRemoveUntil('/home', (route) => false);
  //   }
  //   else {
  //     Navigator.of(context).pushNamedAndRemoveUntil('/login', (route) => false);
  //   }
  //
  //
  // }
  // sign in user
  void signInUser(
      {required BuildContext context,
      required String email,
      required String password,
      required String tokencap}) async {
    try {
      // print(email);
      // print(password);
      http.Response res = await http.post(
        Uri.parse(signinRoute),
        body: jsonEncode(
            {'EmailUser': email, 'password': password, 'tokencap': tokencap}),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );
      httpErrorHandle(
        response: res,
        context: context,
        onSuccess: () async {
          // if(res.statusCode==200){
          print(200);
          SharedPreferences prefs = await SharedPreferences.getInstance();

          UserApp userApp = UserApp.fromMap(json.decode(res.body));
          Provider.of<MyUsersApp_Provider>(context, listen: false).setUserApp(
              userApp, jsonDecode(res.body)['token']); //.setUser(res.body);
          await prefs.setString('x-auth-token', jsonDecode(res.body)['token']);
          String role = userApp.role!;

          if (role == 'developer') {
            Navigator.of(context)
                .pushNamedAndRemoveUntil('/homedeveloper', (route) => false);
          } else if (role == 'FullAdmin') {
            Navigator.of(context)
                .pushNamedAndRemoveUntil('/home', (route) => false);
          } else if (role == 'store') {
            Navigator.of(context)
                .pushNamedAndRemoveUntil('/home', (route) => false);
          } else if (role == 'user') {
            Navigator.of(context)
                .pushNamedAndRemoveUntil('/home', (route) => false);
          } else {
            Navigator.of(context)
                .pushNamedAndRemoveUntil('/login', (route) => false);
          }

          // }
        },
      );
    } catch (e) {
      showSnackBar(context, e.toString());
    }
  }

  // get user data
  Future<bool> getUserData(
    BuildContext context,
  ) async {
    bool checkAuth = false;
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();

      String? token = prefs.getString('x-auth-token');

      if (token == null) {
        prefs.setString('x-auth-token', '');
        checkAuth = false;
      } else if (token.isNotEmpty) {
        var tokenRes = await http.post(
          Uri.parse(tokenIsValid),
          headers: <String, String>{
            'Content-Type': 'application/json; charset=UTF-8',
            'x-auth-token': token
          },
        );

        var response = jsonDecode(tokenRes.body);

        if (response['status'] == true) {
          //
          // http.Response userRes = await http.get(
          //   Uri.parse(UserDataRoute),
          //   headers: <String, String>{
          //     'Content-Type': 'application/json; charset=UTF-8',
          //     'x-auth-token': token
          //   },
          // );

          UserApp userApp = UserApp.fromMap(response['user']);
          var userProvider =
              Provider.of<MyUsersApp_Provider>(context, listen: false);
          userProvider.setUserApp(userApp, token);
          checkAuth = true;
        }
      } else {
        prefs.setString('x-auth-token', '');
        var userProvider =
            Provider.of<MyUsersApp_Provider>(context, listen: false);
        userProvider.setUserApp(UserApp.fromMap(UserApp.staticToJsonID()), '');
        checkAuth = false;
      }

      return checkAuth;
    } catch (e) {
      showSnackBar(context, e.toString());
      checkAuth = false;
      return checkAuth;
    }
  }

  Future<bool> updatePassword(String oldPassword, String newPassword,
      String token, String id, BuildContext context,
      [bool mounted = true]) async {
    bool updatePass = false;

    String id = '';
    String colData = jsonEncode(
        {'oldPassword': oldPassword, 'newPassword': newPassword, 'id': id});
    http.Response res = await http.post(
      Uri.parse(changePasswordRoute),
      headers: {
        'Content-Type': 'application/json; charset=UTF-8',
        'x-auth-token': token,
      },
      body: colData,
    );

    httpErrorHandle(
      response: res,
      context: context,
      onSuccess: () {
        showSnackBar(context, 'User Update Successfully!');
        // Navigator.pop(context);
      },
    );
    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);

      final socketService = Provider.of<SocketService>(context, listen: false);
      socketService.socket.emit(
          'manageuser',
          //collection,doc,id,typeAct,typeOpj,sender
          {
            'collection': UserApp.staticNameCollection(),
            'doc': 'doc', // User Id
            'id': id, // Room Id
            'typeAct': 'update',
            'typeOpj': UserApp.staticNameCollection(),
            'sender': token,
          });

      if (mounted == true) {
        final userProvider =
            Provider.of<MyUsersApp_Provider>(context, listen: false);

        userProvider.setUserApp(UserApp.fromMap(json.decode(res.body)), token);
      }

      updatePass = true;
    } else {
      updatePass = false; // '';
    }

    /////////////////

    return updatePass;
  }

  void logOut(BuildContext context, [bool mounted = true]) async {
    try {
      SharedPreferences sharedPreferences =
          await SharedPreferences.getInstance();
      await sharedPreferences.setString('x-auth-token', '');
      var userProvider =
          Provider.of<MyUsersApp_Provider>(context, listen: false);
      userProvider.setUserApp(UserApp.fromMap(UserApp.staticToJsonID()), '');
      // checkAuth=false;
//Navigator.of(context) Do not use BuildContexts across async gaps
//       if (!mounted) return;
      // Navigator.of(context).pushAndRemoveUntil( MaterialPageRoute(builder: (_) =>  WhatsAppLoginSignup()  ), (Route<dynamic> route) => false);
      // Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false);

      await Future.delayed(Duration(milliseconds: 300), () {
        Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false);
      });
    } catch (e) {
      showSnackBar(context, e.toString());
    } finally {}
  }

  Future<String> UpdateUserImageB64SDBColUser(
      collection,
      String id,
      doc,
      String token,
      String blop,
      String filename,
      String mime,
      int filesize,
      BuildContext context) async {
    String id = '';
    String colData = jsonEncode({
      'collection': collection,
      'id': id,
      'doc': doc,
      'blop': blop,
      'filename': filename,
      'mime': mime,
      'filesize': filesize
    });
    http.Response res = await http.post(
      Uri.parse(UpdateUserImageB64SDBColUserRoute),
      headers: {
        'Content-Type': 'application/json; charset=UTF-8',
        'x-auth-token': token,
      },
      body: colData,
    );
    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);

      final socketService = Provider.of<SocketService>(context, listen: false);
      socketService.socket.emit(
          'manageuserGCESadmin',
          //collection,doc,id,typeAct,typeOpj,sender
          {
            'collection': UserApp.staticNameCollection(),
            'doc': doc, // User Id
            'id': id, // Room Id
            'typeAct': 'update',
            'typeOpj': UserApp.staticNameCollection(),
            'sender': token,
          });
      return id = data['id'];
    } else {
      return '';
    }
    // httpErrorHandle(
    //   response: res,
    //   context: context,
    //   onSuccess: () {
    //     showSnackBar(context, 'Update image  Successfully!');
    //   },
    // );
  }

  //delete list
  Future<bool> DeleteUser(String id, String token, BuildContext context) async {
    bool itsdel = false;
    try {
      print('DeleteUser');
      print(id);
      http.Response res = await http.post(
        Uri.parse(delete_MyAccount),
        headers: {
          'Content-Type': 'application/json; charset=UTF-8',
          'x-auth-token': token,
        },
        body: jsonEncode({
          'id': id,
          'token': token,
        }),
      );
      httpErrorHandle(
        response: res,
        context: context,
        onSuccess: () {
          showSnackBar(context, 'User deleted Successfully!');
          // Navigator.pop(context);
        },
      );
      if (res.statusCode == 200) {
        itsdel = true;
        // final  socketService = Provider.of<SocketService>(context, listen: false);
        // socketService.socket.emit('manageuserGCESadmin',
        //     //collection,doc,id,typeAct,typeOpj,sender
        //     {
        //       'collection': UserApp.staticNameCollection(),
        //       'doc': 'userApp', // User Id
        //       'id': id, // Room Id
        //       'typeAct': 'delete',
        //       'typeOpj': UserApp.staticNameCollection(),
        //       'sender': token,
        //     }
        // );
      } else {
        itsdel = false;
      }
    } catch (exp) {
      print(exp.toString());
      itsdel = false;
    } finally {
      return itsdel;
    }
  }

  Future<void> sendMessageByPhoneNum(
      BuildContext context, String token, String StrOPT, String number) async {
    try {
      String message = "لتاكيد عملية الحدف، استخدم الرمز \n $StrOPT";

      print(message);

      String colData = jsonEncode({'mob': number, 'msg': message});
      http.Response res = await http.post(
        Uri.parse(MobiSender),
        headers: {
          'Content-Type': 'application/json; charset=UTF-8',
          'x-auth-token': token.toString(),
        },
        body: colData,
      );

      print(res.body);
      httpErrorHandle(
        response: res,
        context: context,
        onSuccess: () {
          // if(showmsg==1)
          //   showSnackBar(context, 'Doc Added Successfully!');
        },
      );
    } catch (exp) {
      print('${exp.toString()}');
    }
  }
}

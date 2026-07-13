import 'dart:convert';
import 'dart:typed_data';

import 'package:juhacar/MyConfigFCM/FCMTokenManager.dart';
import 'package:juhacar/constants/utils.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:juhacar/model/userapp.dart';
import 'package:juhacar/pages/aaaMapPage/home_hub/app_startup_hub_screen.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/constants/firebase_schema.dart';
import 'package:juhacar/firebase_options.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class AuthService {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  Future<void> _registerPushAfterLogin(BuildContext context) async {
    try {
      final user = Provider.of<MyUsersApp_Provider>(context, listen: false).userApp;
      final oldFcm = user.tokenFMC?.toString() ?? '';
      print('[DNZ] _registerPushAfterLogin userId=${user.id}');
      await FCMTokenManager().initializeFCM(context, oldFcm);
    } catch (e) {
      print('[DNZ] _registerPushAfterLogin error: $e');
    }
  }

  String _normalizePhone(String value) {
    String trimmed = value.trim().replaceAll(' ', '');
    if (trimmed.startsWith('+')) {
      return trimmed;
    }
    if (trimmed.startsWith('0')) {
      return '+964${trimmed.substring(1)}';
    }
    if (trimmed.startsWith('964')) {
      return '+$trimmed';
    }
    return '+964$trimmed';
  }

  String _phoneAliasEmail(String phone) {
    final normalized = _normalizePhone(phone).replaceAll('+', '');
    return '$normalized@auth.juhacar.app';
  }

  Map<String, dynamic> _safeUserMap(Map<String, dynamic> source, String uid) {
    final map = Map<String, dynamic>.from(source);
    map['id'] = (map['id'] ?? uid).toString();
    map['created'] = (map['created'] is Timestamp)
        ? (map['created'] as Timestamp).toDate().toIso8601String()
        : (map['created'] ?? DateTime.now().toIso8601String()).toString();
    map['lastchangesession'] = (map['lastchangesession'] is Timestamp)
        ? (map['lastchangesession'] as Timestamp).toDate().toIso8601String()
        : (map['lastchangesession'] ?? DateTime.now().toIso8601String()).toString();
    map['urlImageAvatar'] = (map['urlImageAvatar'] is Map<String, dynamic>)
        ? map['urlImageAvatar']
        : <String, dynamic>{};
    map['StoreUrlLogo'] = (map['StoreUrlLogo'] is Map<String, dynamic>)
        ? map['StoreUrlLogo']
        : <String, dynamic>{};
    return map;
  }

  Future<UserApp> _upsertAndGetUserDoc({
    required String uid,
    required String phone,
    required String name,
  }) async {
    final ref = _firestore.collection(UserApp.staticNameCollection()).doc(uid);
    final now = DateTime.now().toIso8601String();
    final snap = await ref.get();

    if (!snap.exists) {
      final userApp = UserApp.fromMap(UserApp.staticToJsonID());
      userApp.id = uid;
      userApp.MobileUser = _normalizePhone(phone);
      userApp.EmailUser = _phoneAliasEmail(phone);
      userApp.NameUser = name.isNotEmpty ? name : userApp.MobileUser;
      userApp.role = 'user';
      userApp.created = DateTime.now();
      userApp.lastchangesession = DateTime.now();
      await ref.set(userApp.toJsonIDAI(), SetOptions(merge: true));
      return userApp;
    }

    await ref.set({'lastchangesession': now}, SetOptions(merge: true));
    final updated = await ref.get();
    final data = _safeUserMap(updated.data() ?? <String, dynamic>{}, uid);
    return UserApp.fromMap(data);
  }

  Future<void> enforceLogoutOnAppUpdate() async {
    final prefs = await SharedPreferences.getInstance();
    final packageInfo = await PackageInfo.fromPlatform();
    final currentVersion = '${packageInfo.version}+${packageInfo.buildNumber}';
    final savedVersion = prefs.getString('app-version');
    if (savedVersion != null && savedVersion != currentVersion) {
      await _firebaseAuth.signOut();
      await prefs.setString('x-auth-token', '');
    }
    await prefs.setString('app-version', currentVersion);
  }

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
      final aliasEmail = _phoneAliasEmail(MobNum);
      UserCredential credential;
      try {
        credential = await _firebaseAuth.createUserWithEmailAndPassword(
          email: aliasEmail,
          password: password,
        );
      } on FirebaseAuthException catch (e) {
        if (e.code == 'email-already-in-use') {
          credential = await _firebaseAuth.signInWithEmailAndPassword(
            email: aliasEmail,
            password: password,
          );
        } else {
          rethrow;
        }
      }
      final uid = credential.user!.uid;
      final userApp = await _upsertAndGetUserDoc(
        uid: uid,
        phone: MobNum,
        name: name,
      );
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('x-auth-token', uid);
      Provider.of<MyUsersApp_Provider>(context, listen: false)
          .setUserApp(userApp, uid);
      idR = uid;
      showSnackBar(context, 'تم تسجيل الدخول بنجاح');
      await _registerPushAfterLogin(context);
      return idR;
    } catch (e) {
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
      final current = _firebaseAuth.currentUser;
      if (current == null) {
        showSnackBar(context, 'يجب تسجيل الدخول اولاً');
        return;
      }
      final userDoc = await _upsertAndGetUserDoc(
        uid: current.uid,
        phone: current.email?.split('@').first ?? current.uid,
        name: current.displayName ?? 'user',
      );
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('x-auth-token', current.uid);
      Provider.of<MyUsersApp_Provider>(context, listen: false)
          .setUserApp(userDoc, current.uid);
      Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false);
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
  Future<void> signInUser(
      {required BuildContext context,
      required String email,
      required String password,
      required String tokencap}) async {
    try {
      final normalizedPhone = _normalizePhone(email);
      final aliasEmail = _phoneAliasEmail(normalizedPhone);
      UserCredential credential;
      try {
        credential = await _firebaseAuth.signInWithEmailAndPassword(
          email: aliasEmail,
          password: password,
        );
      } on FirebaseAuthException catch (e) {
        // بعض إعدادات Firebase ترجع invalid-credential بدل user-not-found.
        // المطلوب هنا: إذا الحساب غير موجود نعتبره إنشاء حساب جديد تلقائياً.
        if (e.code == 'user-not-found' || e.code == 'invalid-credential') {
          try {
            credential = await _firebaseAuth.createUserWithEmailAndPassword(
              email: aliasEmail,
              password: password,
            );
            showSnackBar(context, 'تم إنشاء حساب جديد وتسجيل الدخول');
          } on FirebaseAuthException catch (createErr) {
            if (createErr.code == 'email-already-in-use') {
              showSnackBar(context, 'الحساب موجود مسبقاً، كلمة السر غير صحيحة');
              return;
            }
            rethrow;
          }
        } else {
          rethrow;
        }
      }

      final uid = credential.user!.uid;
      final userApp = await _upsertAndGetUserDoc(
        uid: uid,
        phone: normalizedPhone,
        name: normalizedPhone,
      );
      if (userApp.isLock == true) {
        await _firebaseAuth.signOut();
        final prefsLocked = await SharedPreferences.getInstance();
        await prefsLocked.setString('x-auth-token', '');
        showSnackBar(
          context,
          'تم حظر حسابك من الإدارة. لا يمكنك تسجيل الدخول.',
        );
        return;
      }
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('x-auth-token', uid);
      Provider.of<MyUsersApp_Provider>(context, listen: false)
          .setUserApp(userApp, uid);
      await _registerPushAfterLogin(context);
      final role = userApp.role ?? 'user';

      if (role == 'developer') {
        Navigator.of(context)
            .pushNamedAndRemoveUntil('/homedeveloper', (route) => false);
      } else if (role == 'FullAdmin' || role == 'store' || role == 'user') {
        Navigator.of(context).pushNamedAndRemoveUntil(
          '/startupHub',
          (route) => false,
          arguments: StartupHubTarget.authenticated,
        );
      } else {
        Navigator.of(context).pushNamedAndRemoveUntil('/login', (route) => false);
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == 'wrong-password') {
        showSnackBar(
          context,
          'الحساب موجود مسبقاً، كلمة السر غير صحيحة',
        );
        return;
      }
      if (e.code == 'too-many-requests') {
        showSnackBar(
          context,
          'تم حظر المحاولات مؤقتاً بسبب كثرة الطلبات. انتظر قليلاً ثم أعد المحاولة.',
        );
        return;
      }
      showSnackBar(context, e.message ?? e.toString());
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
      final prefs = await SharedPreferences.getInstance();
      final currentUser = _firebaseAuth.currentUser;
      if (currentUser == null) {
        await prefs.setString('x-auth-token', '');
        Provider.of<MyUsersApp_Provider>(context, listen: false)
            .setUserApp(UserApp.fromMap(UserApp.staticToJsonID()), '');
        return false;
      }

      final uid = currentUser.uid;
      final doc = await _firestore.collection(UserApp.staticNameCollection()).doc(uid).get();
      if (!doc.exists) {
        await _firebaseAuth.signOut();
        await prefs.setString('x-auth-token', '');
        return false;
      }
      final userData = _safeUserMap(doc.data() ?? <String, dynamic>{}, uid);
      final userApp = UserApp.fromMap(userData);
      if (userApp.isLock == true) {
        await _firebaseAuth.signOut();
        await prefs.setString('x-auth-token', '');
        Provider.of<MyUsersApp_Provider>(context, listen: false)
            .setUserApp(UserApp.fromMap(UserApp.staticToJsonID()), '');
        return false;
      }
      Provider.of<MyUsersApp_Provider>(context, listen: false)
          .setUserApp(userApp, uid);
      await prefs.setString('x-auth-token', uid);
      checkAuth = true;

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
    try {
      final user = _firebaseAuth.currentUser;
      if (user == null || user.email == null) {
        return false;
      }
      final credential = EmailAuthProvider.credential(
        email: user.email!,
        password: oldPassword,
      );
      await user.reauthenticateWithCredential(credential);
      await user.updatePassword(newPassword);
      showSnackBar(context, 'User Update Successfully!');
      return true;
    } catch (e) {
      showSnackBar(context, e.toString());
      return false;
    }
  }

  Future<bool> resetPasswordByVerifiedPhoneToken({
    required BuildContext context,
    required String phoneIdToken,
    required String newPassword,
  }) async {
    try {
      if (phoneIdToken.trim().isEmpty) {
        showSnackBar(context, 'رمز التحقق غير صالح');
        return false;
      }
      if (newPassword.trim().length < 6) {
        showSnackBar(context, 'كلمة السر يجب ان تكون 6 احرف او اكثر');
        return false;
      }

      final projectId = DefaultFirebaseOptions.currentPlatform.projectId;
      final region = 'us-central1';
      final uri = Uri.parse(
        'https://$region-$projectId.cloudfunctions.net/resetPasswordByVerifiedPhone',
      );

      final response = await http.post(
        uri,
        headers: const {'Content-Type': 'application/json'},
        body: jsonEncode({
          'idToken': phoneIdToken.trim(),
          'newPassword': newPassword.trim(),
        }),
      );

      if (response.statusCode == 200) {
        showSnackBar(context, 'تم تغيير كلمة السر بنجاح');
        return true;
      }

      String message = 'فشل تغيير كلمة السر';
      try {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        message = (data['message'] ?? message).toString();
      } catch (_) {}
      showSnackBar(context, message);
      return false;
    } catch (e) {
      showSnackBar(context, e.toString());
      return false;
    }
  }

  void logOut(BuildContext context, [bool mounted = true]) async {
    try {
      SharedPreferences sharedPreferences =
          await SharedPreferences.getInstance();
      await _firebaseAuth.signOut();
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
    try {
      final uid = _firebaseAuth.currentUser?.uid ?? id;
      if (uid.isEmpty) return '';

      Uint8List bytes = base64Decode(blop);
      final storagePath = 'users/$uid/avatar/$filename';
      final ref = _storage.ref().child(storagePath);
      await ref.putData(bytes, SettableMetadata(contentType: mime));
      final downloadUrl = await ref.getDownloadURL();
      final avatarMap = {
        'filename': filename,
        'mime': mime,
        'filesize': filesize,
        'url': downloadUrl,
        'path': storagePath,
      };

      await _firestore.collection(UserApp.staticNameCollection()).doc(uid).set(
        {
          UserApp.urlImageAvatarFN(): avatarMap,
          'lastchangesession': DateTime.now().toIso8601String(),
        },
        SetOptions(merge: true),
      );
      Provider.of<MyUsersApp_Provider>(context, listen: false)
          .setUserAppImageAvatar(avatarMap);
      return uid;
    } catch (e) {
      showSnackBar(context, e.toString());
      return '';
    }
  }

  //delete list
  Future<bool> DeleteUser(String id, String token, BuildContext context) async {
    bool itsdel = false;
    try {
      await _firestore.collection(FirebaseSchema.users).doc(id).delete();
      if (_firebaseAuth.currentUser?.uid == id) {
        await _firebaseAuth.currentUser?.delete();
      }
      showSnackBar(context, 'User deleted Successfully!');
      itsdel = true;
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
      await _firestore.collection('sms_requests').add({
        'phone': number,
        'message': message,
        'createdAt': DateTime.now().toIso8601String(),
      });
    } catch (exp) {
      print('${exp.toString()}');
    }
  }
}

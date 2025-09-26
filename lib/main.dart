import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui';
import 'package:app_badge_plus/app_badge_plus.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:juhacar/MyConfigFCM/NotificationApi.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/model/juhacarModels/ConvMessageModel.dart';
import 'package:juhacar/pages/aaaMapPage/Add_Ask_juha/AddEditAsk/Add_Juha_ASK_AI.dart';
import 'package:juhacar/pages/aaaMapPage/HomeScreen/HomeScreenPage.dart';
import 'package:juhacar/pages/aaaMapPage/addReelsCore/ADdJustReels.dart';
import 'package:juhacar/pages/aaaMapPage/addReelsCore/ListUserReels/ListUserReels.dart';
import 'package:juhacar/pages/aaaMapPage/addpost/MainSteperADSAddEdit.dart';
import 'package:juhacar/pages/aaaMapPage/Add_Ask_juha/mainASKStage.dart';
import 'package:juhacar/pages/aaaMapPage/message/ItemInConversationsRoom/chat_screen.dart';
import 'package:juhacar/pages/aaaMapPage/message/toWhere.dart';
import 'package:juhacar/pages/aaaMapPage/notifcation/notifcation_mainscreen.dart';
import 'package:juhacar/pages/aaaMapPage/plan/MainWalletStage.dart';
import 'package:juhacar/pages/aaaMapPage/plan/plans_screen.dart';
import 'package:juhacar/pages/aaaMapPage/profile/MyCarDir/MyCarMainPage.dart';
import 'package:juhacar/pages/aaaMapPage/profile/profile_screen.dart';
import 'package:juhacar/hayderWid/AdvanceKeybord.dart';
import 'package:juhacar/pages/developer/MainDeveloperAdminGroupPage.dart';
import 'package:juhacar/provider/ActionBar_provider.dart';
import 'package:juhacar/provider/AdminOrganization_Provider.dart';
import 'package:juhacar/provider/AskCoreBtnBar_provider.dart';
import 'package:juhacar/provider/AskTabFilterProvider.dart';
import 'package:juhacar/provider/CountAllTypeProvider.dart';
import 'package:juhacar/provider/DepartmentAndCategory_Provider.dart';
import 'package:juhacar/provider/EIMSDefine_Provider.dart';
import 'package:juhacar/provider/GAChatListenerAndRoomId.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/GStoreListManagement.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/IndexMainISO_provider.dart';
import 'package:juhacar/provider/IndexSideMenuWeb_provider.dart';
import 'package:juhacar/provider/IndexTabMobilePage_provider.dart';
import 'package:juhacar/provider/JuhaDataProvider.dart';
import 'package:juhacar/provider/LoadingProvider.dart';
import 'package:juhacar/provider/ManageGenerateMod_Provider.dart';
import 'package:juhacar/provider/ManageUsersApp_Provider.dart';
import 'package:juhacar/provider/MediaManager_Provider.dart';
import 'package:juhacar/provider/MenuProController.dart';
import 'package:juhacar/provider/Mida_provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/provider/Organization_Provider.dart';
import 'package:juhacar/provider/SelectedIndexCoreToReviweProvider.dart';
import 'package:juhacar/provider/ViewEditAvatar.dart';
import 'package:juhacar/provider/ViewEditBasicInfopersonal.dart';
import 'package:juhacar/provider/dataBaseProvider.dart';
import 'package:juhacar/provider/GRefreshWidget_provider.dart';
import 'package:juhacar/ramiwork/provider/markets/markets_provider.dart';
import 'package:juhacar/ramiwork/provider/plan/plan_provider.dart';
import 'package:juhacar/provider/fillter_provider.dart';
import 'package:juhacar/provider/search_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toastification/toastification.dart';
import 'package:uuid/uuid.dart';
import 'SocketServices/socket.dart';
import 'buildSqlLiteBuilder/JuhaDataBase.dart';
import 'model/juhacarModels/NotificationModel.dart';
import 'pages/SkipSpace/SkipHomeDir/SkipHomeScreenPage.dart';
import 'pages/SkipSpace/skipProfile/profile_screen.dart';
import 'pages/WebLangingPage/tearmsandcondition/PP.dart';
import 'pages/WebLangingPage/tearmsandcondition/TC.dart';
import 'pages/aaaMapPage/ManageStore/store_Sliver_profile_screen.dart';
import 'pages/aaaMapPage/addpost/MediaOfCore/AddAds_video_player_screen.dart';
import 'pages/aaaMapPage/Add_Ask_juha/ask_user/ask_user_details_screen.dart';
import 'pages/aaaMapPage/authAIpages/LoginAIpage.dart';
import 'pages/WebLangingPage/LandingPage.dart';
import 'pages/aaaMapPage/authPages/OptWithBlackCard.dart';
import 'pages/aaaMapPage/markets/markets_screen.dart';
import 'pages/splashPages/splashintro.dart';
import 'firebase_options.dart';
import 'pages/aaaMapPage/view_mode/AllViewResultFromSearch.dart';
import 'provider/GConversationsProvider.dart';
import 'provider/GCoreMainProvider.dart';
import 'provider/GlobalKeyStatusForm_Provider.dart';
import 'package:intl/date_symbol_data_local.dart';

var uuid = Uuid();
int idNoti = 100;
Future<void> saveIntToSharedPreferences(String key, int value) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.setInt(key, value); // Save the int value
  print("Saved $key: $value to SharedPreferences");
}

Future<int?> readIntFromSharedPreferences(String key) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  int? value = prefs.getInt(key); // Retrieve the int value
  print("Read $key: $value from SharedPreferences");
  return value; // Return the value (it can be null if the key does not exist)
}

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // try {
  //   await saveToSharedPreferences('lastNotification_main', jsonEncode(message.data));
  //   // Decode the notification data
  //   Map<String, dynamic> notiForReceiver = message.data['NotiForReceiver'] != null
  //       ? jsonDecode(message.data['NotiForReceiver'])
  //       : NotificationModel.staticToJsonID();
  //
  //   // Create NotificationModel object
  //   NotificationModel forSqlToSaveNewNotification = NotificationModel.fromMapID(
  //     message.data['NotiID'] , // Generate ID if not provided
  //     notiForReceiver,
  //   );
  //
  //   // Populate additional fields for the notification
  //   forSqlToSaveNewNotification.Index =7;//id++ ;
  //   forSqlToSaveNewNotification.status = 'new';
  //   forSqlToSaveNewNotification.created_at = DateTime.now().toUtc();
  //   forSqlToSaveNewNotification.seen_at = DateTime.now().toUtc();
  //   forSqlToSaveNewNotification.expire_at = DateTime.now().toUtc().add(const Duration(hours: 1));
  //
  //
  //
  //   // Save the notification in SQLite
  //   // await JuhaDataBase.instance.create(forSqlToSaveNewNotification);
  //   // Save to SQLite
  //   // List<BaseModel> models = [NotificationModel()];
  //   // await JuhaDataBase.instance.database;
  //   // await JuhaDataBase.instance.create(forSqlToSaveNewNotification);
  //   final db = await JuhaDataBase.instance.database;
  //   final id = await db.insert(NotificationModel().nameCollection(), forSqlToSaveNewNotification.toLightJsonID());
  //   print("Notification stored successfully in SQLite");
  //
  //   // Optionally show a local notification
  //   await NotificationApi.pushNotification(id, message, 2);
  //
  // } catch (exp, stackTrace) {
  //   // Handle errors gracefully
  //   print("Error processing background notification: $exp");
  //   print("StackTrace: $stackTrace");
  // }

  //
  // // save to local
  // try{
  //   final currentContext = MyApp.navigatorKey.currentContext!;
  //
  //   // if(currentContext !=null){
  //
  //
  //   GSpecialLocalDataProvider gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(currentContext, listen: false);
  //   Map<String, dynamic> notiForReceiver =message.data['NotiForReceiver']!=null? jsonDecode(message.data['NotiForReceiver']):NotificationModel.staticToJsonID();
  //   //new save noti to local
  //
  //     NotificationModel forSqlToSaveNewNotification = NotificationModel.fromMapID(message.data['NotiID']??'$id', notiForReceiver);
  //     // forSqlToSaveNewNotification.id =uuid.v4().toString();
  //     forSqlToSaveNewNotification.Index =id;
  //     forSqlToSaveNewNotification.status ='new';
  //     forSqlToSaveNewNotification.created_at =DateTime.now().toUtc();// forSqlToSaveNewNotification.created_at!.toIso8601String() : '';
  //     forSqlToSaveNewNotification.seen_at=DateTime.now().toUtc();//!= null ? forSqlToSaveNewNotification.seen_at!.toIso8601String() : '';
  //     forSqlToSaveNewNotification.expire_at=DateTime.now().toUtc().add(Duration(hours: 1));// != null ? forSqlToSaveNewNotification.expire_at!.toIso8601String() : '';
  //
  //             // تخزين الإشعار في SQLite باستخدام JuhaDataBase
  //             JuhaDataBase.instance.create(forSqlToSaveNewNotification).then((onValue){
  //
  //
  //             }
  //             );
  //     //await logToFile("Notification stored successfully");
  //
  //
  //       }catch(exp, stackTrace) {
  //         print("Error: $exp");
  //         print("StackTrace: $stackTrace");
  //         // logToFile("Error storing notification $id : $exp\n$stackTrace").then((ondod){});
  //       }
  //     //end save to local
  try {
    idNoti++;
    await NotificationApi.pushNotification(idNoti, message, 2);
    await saveIntToSharedPreferences('idNoti', idNoti);
    // await logToFile("Notification stored successfully");
  } catch (e) {
    // await logToFile("Error: $e");
  }
}

void main() async {
  Provider.debugCheckInvalidValueType = null;
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('ar', null);

  // NotificationApi.init();
  if (kIsWeb == false) {
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(
          name: "juhacar", options: DefaultFirebaseOptions.currentPlatform);
    }
    NotificationApi.init();
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
    // Read from SharedPreferences
    // Read the int value
    int? userIdNoti = await readIntFromSharedPreferences('idNoti');
    if (userIdNoti != null) {
      idNoti = userIdNoti++;
    }
  }

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]).then((_) {
    runApp(MyApp());
  });
}

class MyApp extends StatefulWidget {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  // final AudioPlayer _audioPlayer = AudioPlayer();
  //  final MyNavigatorObserver navigatorObserver = MyNavigatorObserver(); // Initialize the custom NavigatorObserver
  //  final RouteObserver<PageRoute> routeObserver = RouteObserver<PageRoute>();

  AppLifecycleState? _appLifecycleState;
//create a method that handles notification

  void notificationHandler() {
    NotificationApi.setupInteractedMessage();
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
    FirebaseMessaging.onMessage.listen((event) async {
      print('forground NotificationApi');

      //new handling message from noti and set in sqllite local
      try {
        Map<String, dynamic> notiForInsertToSQL =
            event.data['NotiForReceiver'] != null
                ? jsonDecode(event.data['NotiForReceiver'])
                : NotificationModel.staticToJsonID();
        // print(notiForInsertToSQL['ActionType']);

        //تثبيت اخر سؤال في المراسلة
        //|| notiForInsertToSQL['ActionType']=='ask'
        if (notiForInsertToSQL['ActionType'] == 'message' ||
            notiForInsertToSQL['ActionType'] == 'ask') {
          Map<String, dynamic> msgForInsertToSQL = event.data['DataOpj'] != null
              ? jsonDecode(event.data['DataOpj'])
              : ConvMessageModel.staticToJsonID();
          print(msgForInsertToSQL);

          ConvMessageModel msj = ConvMessageModel.fromMap(msgForInsertToSQL);
          // gCoreMainProvider.addMessageTochats(context,msj);
          JuhaDataBase.instance
              .deleteByCoreIdFN_And_Id_ConversationFN(
                  msj.CoreId.toString(), msj.Id_Conversation.toString())
              .then((_) {
            print('deleteByCoreIdFN_And_Id_ConversationFN from light');
            JuhaDataBase.instance.create(msj).then((onCrt) {
              print('insert to light');
              GSpecialLocalDataProvider gSpecialLocalDataProvider =
                  Provider.of<GSpecialLocalDataProvider>(
                      MyApp.navigatorKey.currentContext!,
                      listen: false);

              gSpecialLocalDataProvider.setOnceLocalMessageModel(msj);
            }).catchError((errorCrt) {
              // Handle potential database insertion errors
              print('errorCrt inserting message: $errorCrt');
              // You might want to display an error message to the user or log the error
            });
          }).catchError((errorCon) {
            // Handle potential database insertion errors
            print('errorCon   message: $errorCon');
            // You might want to display an error message to the user or log the error
          });
        }
      } catch (expInser) {}

      //end handling to SQLlite
      idNoti++;
      await NotificationApi.pushNotification(idNoti, event, 1);
      await saveIntToSharedPreferences('idNoti', idNoti);

      WidgetsBinding.instance.addPostFrameCallback((_) async {
        // Future.delayed(Duration(milliseconds: 500), () {
        final currentContext = MyApp.navigatorKey.currentContext;

        // final currentContext = navigatorObserver.currentContext;

        if (currentContext != null) {
          GSpecialLocalDataProvider gSpecialLocalDataProvider =
              Provider.of<GSpecialLocalDataProvider>(currentContext,
                  listen: false);
          Map<String, dynamic> notiForReceiver =
              event.data['NotiForReceiver'] != null
                  ? jsonDecode(event.data['NotiForReceiver'])
                  : NotificationModel.staticToJsonID();

          if (Platform.isIOS || Platform.isAndroid) {
            // NotificationModel? notificationModel =await     gSpecialLocalDataProvider.getNotificationById(event.data['NotiID']??'');

            // if(notificationModel !=null)
            toastification.show(
              context: currentContext,
              title: Text(
                event.notification!.title.toString(),
                style:
                    TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
              description: Text(
                event.notification!.body.toString(),
                style: TextStyle(color: Colors.white),
              ),
              icon: CircleAvatar(
                backgroundColor: Colors.black,
                backgroundImage: NetworkImage(
                  '$imageload${notiForReceiver['sender_image'].toString()}', // Ensure 'url' or relevant property is used correctly here.
                  headers: {
                    'Content-Type': 'application/json; charset=UTF-8',
                    'x-auth-token': 'token'.toString(),
                  },
                ),
                radius: 28,
              ),
              backgroundColor: Colors.blueAccent.shade200,
              autoCloseDuration: Duration(seconds: 5),
              callbacks: ToastificationCallbacks(
                onTap: (toastItem) async {
                  switch (notiForReceiver['ActionType']) {
                    case 'like':
                      {
                        break;
                      }
                    case 'view':
                      {
                        break;
                      }
                    case 'message':
                      {
                        print(
                            'currentContext.widget.runtimeType: ${currentContext.widget.runtimeType}');

                        // if (currentContext.widget.runtimeType != MainHomeScreen) {
                        //   Navigator.pushNamedAndRemoveUntil(
                        //     currentContext,
                        //     '/home',
                        //         (Route<dynamic> route) => false,
                        //   );
                        // } else {
                        //   print('You are already on the home screen.');
                        // }
                        String CoreId = notiForReceiver['idObject'] ?? '';
                        ToWhereListOrRoomFromIneerOurOuter(
                            CoreId, notiForReceiver['titleObject']);
                        break;
                      }
                    case 'ask':
                      {
                        // // Instead of Navigator.popUntil, use pushNamedAndRemoveUntil
                        // if (ModalRoute.of(currentContext)?.settings.name != '/home') {
                        //   Navigator.pushNamedAndRemoveUntil(
                        //     currentContext,
                        //     '/home',
                        //         (Route<dynamic> route) => false, // قم بإزالة كل المسارات حتى الصفحة الرئيسية
                        //   );
                        // } else {
                        //   print("أنت بالفعل في الصفحة الرئيسية، لا حاجة للتوجيه.");
                        // }
                        String CoreId = notiForReceiver['idObject'] ?? '';
                        ToWhereListOrRoomFromIneerOurOuter(
                            CoreId, notiForReceiver['titleObject']);
                        break;
                      }
                    default:
                      {
                        Navigator.of(currentContext)
                            .pushNamed('/notification-page');
                      }
                  }
                  await gSpecialLocalDataProvider
                      .updateLocalNotificationModelSetSeen(
                          notiForReceiver['id']);
                  toastification.dismiss(toastItem);
                },
                onDismissed: (toastItem) async {
                  // Stop the sound when the toast is dismissed
                  // await _audioPlayer.stop();
                },
              ),
            );
          }

// final currentContext = MyApp.navigatorKey.currentContext;
// GSpecialLocalDataProvider gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(currentContext, listen: false);
          gSpecialLocalDataProvider.getLocalNotificationModel();

//hwer
        }
        // });
      }); //WidgetsBinding
    });
  }

  void clearBadge() {
    if (!kIsWeb) {
      try {
        AppBadgePlus.updateBadge(0);
      } catch (e) {
        debugPrint("Badge update failed: $e");
      }
    } else {
      debugPrint("AppBadgePlus is not supported on the web.");
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    print('b 3');
    notificationHandler();
    // FlutterAppBadger.removeBadge();
    clearBadge();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    // FlutterAppBadger.removeBadge();
    clearBadge();
    print('b 2');
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.resumed) {
      Future.delayed(Duration(milliseconds: 500), () {
        WidgetsBinding.instance.addPostFrameCallback((_) async {
          final currentContext = MyApp.navigatorKey.currentContext;
          if (currentContext != null) {
            GSpecialLocalDataProvider gSpecialLocalDataProvider =
                Provider.of<GSpecialLocalDataProvider>(currentContext,
                    listen: false);
            MyUsersApp_Provider myUsersApp_Provider =
                Provider.of<MyUsersApp_Provider>(currentContext, listen: false);
            gSpecialLocalDataProvider.getNotificationModelFromServerById(
                myUsersApp_Provider.userApp.token.toString(),
                myUsersApp_Provider.userApp.id.toString());
          }
        });
        print('try clear');
        // FlutterAppBadger.removeBadge();
        clearBadge();
        NotificationApi.clearAlNotiBadge();
      });
    } else if (state == AppLifecycleState.inactive) {}
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<SearchProvider>(
            create: (context) => SearchProvider()),
        ChangeNotifierProvider<FilterProvider>(
            create: (context) => FilterProvider()),
        ChangeNotifierProvider<MarketsProvider>(
            create: (context) => MarketsProvider()),
        ChangeNotifierProvider<PlanProvider>(
            create: (context) => PlanProvider()),
        ChangeNotifierProvider<GlobalKeyStatusForm_Provider>(
            create: (context) => GlobalKeyStatusForm_Provider()),
        ChangeNotifierProvider(create: (_) => CountAllTypeProvider()),
        ChangeNotifierProvider<MyUsersApp_Provider>(
            create: (_) => MyUsersApp_Provider()),
        ChangeNotifierProvider<IndexTabMobilePageprovider>(
            create: (_) => IndexTabMobilePageprovider()),
        ChangeNotifierProvider<MenuProController>(
            create: (_) => MenuProController()),
        ChangeNotifierProvider<ViewEditAvatarProvider>(
            create: (_) => ViewEditAvatarProvider()),
        ChangeNotifierProvider<ViewEditBasicInfopersonal>(
            create: (_) => ViewEditBasicInfopersonal()),
        ChangeNotifierProvider<IndexSideMenuWebProvider>(
            create: (_) => IndexSideMenuWebProvider()),
        ChangeNotifierProvider<IndexMainISO_provider>(
            create: (_) => IndexMainISO_provider()),
        ChangeNotifierProvider<OrganizationModelAddEditBuffer_Provider>(
            create: (_) => OrganizationModelAddEditBuffer_Provider()),
        ChangeNotifierProvider<dataBaseProvider>(
            create: (_) => dataBaseProvider()),
        ChangeNotifierProvider<Media_Provider>(create: (_) => Media_Provider()),
        ChangeNotifierProvider<GSpecialLocalDataProvider>(
            create: (_) => GSpecialLocalDataProvider()),
        ChangeNotifierProvider<GConversationsProvider>(
            create: (_) => GConversationsProvider()),
        ChangeNotifierProvider(create: (_) => LoadingProvider()),
        ChangeNotifierProvider<SocketService>(create: (_) => SocketService()),
        ChangeNotifierProvider<ManageGenerateMod_Provider>(
            create: (_) => ManageGenerateMod_Provider()),
        ChangeNotifierProvider<ManageUsersAppAddEditBuffer_Provider>(
            create: (_) => ManageUsersAppAddEditBuffer_Provider()),
        ChangeNotifierProvider<MediaManagerAddEditBuffer_Provider>(
            create: (_) => MediaManagerAddEditBuffer_Provider()),
        ChangeNotifierProvider<ActionBar_provider>(
            create: (_) => ActionBar_provider()),
        ChangeNotifierProvider<GRefreshWidget_provider>(
            create: (_) => GRefreshWidget_provider()),
        ChangeNotifierProvider<JuhaDataProvider>(
            create: (_) => JuhaDataProvider()),
        ChangeNotifierProvider<SelectedIndexCoreToReviweProvider>(
            create: (_) => SelectedIndexCoreToReviweProvider()),
        ChangeNotifierProvider<AskCoreBtnBar_provider>(
            create: (_) => AskCoreBtnBar_provider()),
        ChangeNotifierProvider<EIMSDefine_Provider>(
            create: (_) => EIMSDefine_Provider()),
        ChangeNotifierProvider<AdminOrganization_Provider3>(
            create: (_) => AdminOrganization_Provider3()),
        ChangeNotifierProvider<GAChatListenerAndRoomId>(
            create: (_) => GAChatListenerAndRoomId()),
        ChangeNotifierProvider(create: (_) => AskTabFilterProvider()),
        ChangeNotifierProxyProvider<SocketService, GeneralProvider_provider>(
          create: (_) => GeneralProvider_provider(null),
          update: (_, socketService, generalProvider) =>
              generalProvider!..updateSocketService(socketService),
        ),
        ChangeNotifierProxyProvider<SocketService, GCoreMainProvider>(
          create: (_) => GCoreMainProvider(),
          update: (_, socketService, gCoreMainProvider) {
            gCoreMainProvider!.initialize(socketService);
            return gCoreMainProvider;
          },
        ),
        ChangeNotifierProvider<DepartmentAndCategory_Provider>(
            create: (_) => DepartmentAndCategory_Provider()),
        ChangeNotifierProvider<GStoreListManagement_provider>(
            create: (_) => GStoreListManagement_provider()),
      ],
      child: ToastificationWrapper(
        child: MaterialApp(
          navigatorObservers: [
            routeObserver,
            routeObserverChat
          ], //navigatorObserver,
          // navigatorObservers: [navigatorObserver],
          debugShowCheckedModeBanner: false,
          scrollBehavior: MyCustomScrollBehavior(),
          title: 'JuhaCar',
          theme: ThemeData(
            fontFamily: 'Cairo', // اسم العائلة كما في pubspec.yaml
            primaryColor: Colors.white,
            primarySwatch: Colors.blue,
            textTheme: TextTheme(
              displayLarge:
                  TextStyle(fontSize: 72.0, fontWeight: FontWeight.bold),
              displayMedium:
                  TextStyle(fontSize: 36.0, fontWeight: FontWeight.bold),
              titleLarge:
                  TextStyle(fontSize: 24.0, fontWeight: FontWeight.bold),
              bodyLarge: TextStyle(fontSize: 16.0, fontFamily: 'Cairo'),
              bodyMedium: TextStyle(fontSize: 14.0, fontFamily: 'Cairo'),
            ),
          ),
          navigatorKey: MyApp.navigatorKey,
          builder: (context, child) {
            return ToastificationConfigProvider(
              config: const ToastificationConfig(
                alignment:
                    Alignment.center, // This aligns the toast to the center
                itemWidth: 440, // Width of each toast notification
                animationDuration: Duration(milliseconds: 500),
              ),
              child: child!,
            );
          },
          initialRoute: '/',
          onGenerateRoute: (settings) {
            switch (settings.name) {
              case '/':
                return MaterialPageRoute(
                    builder: (context) =>
                        kIsWeb == true ? LandingPage() : SplashIntro());

              case '/pp':
                return MaterialPageRoute(
                    builder: (context) => PrivacyPolicyPage());
              case '/tc':
                return MaterialPageRoute(builder: (context) => TermCondition());
              case '/content':
                return MaterialPageRoute(builder: (context) {
                  return Scaffold(
                      backgroundColor: Colors.white, body: AdvanceKeybord());
                });
              case '/login':
                // return MaterialPageRoute(builder: (context) => WhatsAppLoginSignup());
                return MaterialPageRoute(builder: (context) => LoginAIPage());
              // return MaterialPageRoute(builder: (context) => EditUserInfoPage());
              //EditUserInfoPage
              case '/SkipHomeScreenPage':
                return MaterialPageRoute(
                    builder: (context) => SkipHomeScreenPage());
              case '/LoginOtpScreen/:MobNum/:id':
                final args = settings.arguments as LoginOtpScreen;
                return MaterialPageRoute(
                    builder: (context) =>
                        LoginOtpScreen(MobNum: args.MobNum, id: args.id));
              case '/home':
                return MaterialPageRoute(
                    builder: (context) => MainHomeScreen());
              case '/homedeveloper':
                return MaterialPageRoute(
                    builder: (context) => MainDeveloperAdminGroupPage());
              case '/profile':
                return MaterialPageRoute(builder: (context) => ProfileScreen());
              case '/skipprofile':
                return MaterialPageRoute(
                    builder: (context) => SkipProfileScreen());
              case '/mycar':
                return MaterialPageRoute(builder: (context) => MyCarMainPAge());
              case '/ASKStage':
                return MaterialPageRoute(
                    builder: (context) => MainAskStageCreateAndListView());
              // return MaterialPageRoute(builder: (context) => AskJuhaItemViewAI());
              case '/ChatScreenJuha':
                return MaterialPageRoute(
                    builder: (context) => MainAskStageCreateAndListView());

              case '/AskJJuhaAddQuestionScreen':
                return MaterialPageRoute(
                    builder: (context) => Add_Juha_ASK_AI());
              case '/AskUserDetailsScreen':
                return MaterialPageRoute(
                    builder: (context) => AskUserDetailsScreen());

              case '/AddReels':
                return MaterialPageRoute(builder: (context) => ADdJustReels());
              case '/Listuserreels':
                return MaterialPageRoute(builder: (context) => Listuserreels());
              case '/notification-page':
                return MaterialPageRoute(
                    builder: (context) => NotificationMainScreen());
              case '/MarketsScreen':
                return MaterialPageRoute(builder: (context) => MarketsScreen());
              case '/yourMarket':
                return MaterialPageRoute(
                    builder: (context) => StoreProfileScreen());
              case '/AddAdsScreen':
                return MaterialPageRoute(
                    builder: (context) => MainSteperADSAddEdit());
              case '/viewmode':
                return MaterialPageRoute(
                    builder: (context) => AllViewResultFromSearch());
              case '/planscreen':
                return MaterialPageRoute(builder: (context) => PlansScreen());
              case '/MainWalletStage':
                return MaterialPageRoute(
                    builder: (context) => MainWalletStage());
              default:
                assert(false, 'Page ${settings.name} not found');
                return MaterialPageRoute(
                    builder: (context) =>
                        kIsWeb == true ? LandingPage() : SplashIntro());
            }
          },
        ),
      ),
    );
  }
}

// class MyNavigatorObserver extends NavigatorObserver {
//   BuildContext? currentContext; // This will store the context of the current page
//
//   @override
//   void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
//     // Update the context when a new route is pushed
//     if (route is MaterialPageRoute) {
//       currentContext = route.subtreeContext;
//     }
//   }
//
//   @override
//   void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
//     // Update the context when a route is popped and you go back to the previous route
//     if (previousRoute is MaterialPageRoute) {
//       currentContext = previousRoute.subtreeContext;
//     }
//   }
// }

class MyCustomScrollBehavior extends MaterialScrollBehavior {
  // Override behavior methods and getters like dragDevices
  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
        // etc.
      };
}

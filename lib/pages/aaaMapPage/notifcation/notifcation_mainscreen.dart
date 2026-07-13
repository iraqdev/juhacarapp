import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart' as intelM;
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/model/juhacarModels/NotificationModel.dart';
import 'package:juhacar/pages/SkipSpace/GotoForLogintoGeustUser.dart';
import 'package:juhacar/pages/aaaMapPage/Add_Ask_juha/AskJuhaItemAI/ExpandableText.dart';
import 'package:juhacar/FunServices/workshop_ask_notification_service.dart';
import 'package:juhacar/pages/aaaMapPage/message/toWhere.dart';
import 'package:juhacar/pages/aaaMapPage/view_mode/post_details_view_mode/PostDetailsScreen.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:provider/provider.dart';

class NotificationMainScreen extends StatefulWidget {
  const NotificationMainScreen({Key? key}) : super(key: key);

  @override
  State<NotificationMainScreen> createState() => _NotificationMainScreenState();
}

class _NotificationMainScreenState extends State<NotificationMainScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  late MyUsersApp_Provider myUsersApp_Provider;
  late GSpecialLocalDataProvider MgSpecialLocalDataProvider;//deleteLocalNotificationModel
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _tabController = TabController(length: 2, initialIndex: 0, vsync: this);
    _tabController.addListener(_handleTabSelection);
    MgSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);//GSpecialLocalDataProvider MgSpecialLocalDataProvider;//deleteLocalNotificationModel
    MgSpecialLocalDataProvider.getLocalNotificationModel();
    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // Consumer<GSpecialLocalDataProvider>(
  // builder: (context, gSpecialLocalDataProvider, child)
  // {
  // int unread=0;
  // unread = gSpecialLocalDataProvider.listLocalNotificationModel.where((test)=>test.status.toString()=='new').toList().length;
  // return ;
  // }
  // )
  @override
  Widget build(BuildContext context) {
    return
      DefaultTabController(
        length: 2,
        child: Consumer<GSpecialLocalDataProvider>(
            builder: (context, gSpecialLocalDataProvider, child) {
          int unread = 0;
          unread = gSpecialLocalDataProvider.listLocalNotificationModel
              .where((test) => test.status.toString() == 'new')
              .toList()
              .length;
          return Directionality(
            textDirection: TextDirection.rtl,
            child: Scaffold(
                appBar: AppBar(
                    automaticallyImplyLeading: false,
                    backgroundColor: ColorsConstant.background,
                    elevation: 0,
                    leading:  IconButton(
  onPressed: () {
    Navigator.of(context).pop();
  },
  icon: const Icon(
    Icons.arrow_back_rounded,
    size: 30,
  ),
  color: Colors.black,
),
                    actions: [

                      Expanded(
                        child: Center(
                          child: const Text(
                            "الاشعارات",
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 26,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
                        child: ElevatedButton.icon(
                          onPressed: () async {
                            // Show confirmation dialog
                            final shouldDelete = await showDialog<bool>(
                              context: context,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  title: Text('تأكيد الحذف'),
                                  content: Text('هل تريد بالتأكيد حذف جميع الإشعارات؟'),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.of(context).pop(false); // Cancel deletion
                                      },
                                      child: Text('لا'),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        Navigator.of(context).pop(true); // Confirm deletion
                                      },
                                      child: Text('نعم'),
                                    ),
                                  ],
                                );
                              },
                            );

                            // If user confirmed, delete all notifications
                            if (shouldDelete == true) {
                              MgSpecialLocalDataProvider.deleteAllLocalNotificationModel();
                            }
                          },
                          icon: Icon(
                            Icons.delete_forever, // Icon for deletion
                            size: 24,
                          ),
                          label: Text('حذف الكل'),
                          style: ElevatedButton.styleFrom(
                            foregroundColor: Colors.white, backgroundColor: Colors.red, // Text and icon color

                          ),
                        ),
                      )



                    ],
                    bottom: TabBar(
                      controller: _tabController,
                      isScrollable: true,
                      onTap: (index) {
                        setState(() {});
                      },
                      indicatorSize: TabBarIndicatorSize.label,
                      // padding: EdgeInsets.only(left: MediaQuery.of(context).size.width * 0.5),
                      padding: EdgeInsets.symmetric(horizontal: 0.0),

                      tabs: [
                        Text(
                          "الكل",
                          style: TextStyle(
                              color: _tabController.index == 1
                                  ? Colors.grey
                                  : Colors.black,
                              fontSize: 20,
                              fontWeight: FontWeight.bold),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              alignment: Alignment.center,
                              width: 20,
                              height: 24,
                              decoration: const BoxDecoration(
                                  color: Colors.red, shape: BoxShape.circle),
                              child: Text(
                                unread > 9 ? '9+' : unread.toString(),
                                style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                            Text(
                              "غير مقروء",
                              style: TextStyle(
                                  color: _tabController.index == 0
                                      ? Colors.grey
                                      : Colors.black,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ],
                    )),
                backgroundColor: ColorsConstant.background,
                body: TabBarView(
                  controller: _tabController,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
//All
                    NotificationListView(
                        listLocalNotificationModel: gSpecialLocalDataProvider
                            .listLocalNotificationModel
                            .toList(),
                        token: myUsersApp_Provider.userApp.token.toString(),
                        MgSpecialLocalDataProvider: MgSpecialLocalDataProvider),
                    //unread
                    NotificationListView(
                        listLocalNotificationModel: gSpecialLocalDataProvider
                            .listLocalNotificationModel
                            .where((test) => test.status.toString() == 'new')
                            .toList(),
                        token: myUsersApp_Provider.userApp.token.toString(),
                        MgSpecialLocalDataProvider: MgSpecialLocalDataProvider),
                  ],
                )),
          );
        }));
  }

  _handleTabSelection() {
    if (_tabController.indexIsChanging) {
      setState(() {});
    }
  }
}

class NotificationListView extends StatefulWidget {
  final List<NotificationModel> listLocalNotificationModel; // Add the list as a final variable
  final String token;
  final GSpecialLocalDataProvider MgSpecialLocalDataProvider;

  const NotificationListView({
    Key? key,
    required this.listLocalNotificationModel,
    required this.token,
    required this.MgSpecialLocalDataProvider, // Required parameter in the constructor
  }) : super(key: key);

  @override
  _NotificationListViewState createState() => _NotificationListViewState();
}

class _NotificationListViewState extends State<NotificationListView> {
  bool loading = false;
  int  loadingIndex = -1;
// Helper function to format the timestamp
  String formatDate(DateTime timestamp) {
    // Arabic months in a list for conversion
    const arabicMonths = [
      'يناير',
      'فبراير',
      'مارس',
      'ابريل',
      'مايو',
      'يونيو',
      'يوليو',
      'أغسطس',
      'سبتمبر',
      'أكتوبر',
      'نوفمبر',
      'ديسمبر'
    ];

    // Get current year
    final currentYear = DateTime.now().year;

    // Get day, month, and time parts
    String day = intelM.DateFormat('d').format(timestamp);
    String month = arabicMonths[timestamp.month - 1]; // Convert month to Arabic
    String time = intelM.DateFormat('h:mm a', 'ar').format(timestamp); // Format time to Arabic (am/pm)

    // If the notification is from a previous year, include the year
    if (timestamp.year < currentYear) {
      return '$day $month ${timestamp.year} في $time'; // Add the year
    }

    // Return the formatted string without the year if it's from the current year
    return '$day $month في $time';
  }

  String showDate(NotificationModel notification) {

    String res = '';
    switch (notification.status) {
      case 'new':
        {
          res = notification.created_at != null
              ? formatDate(notification.created_at!.toLocal())
              : 'منذ مدة';
          break;
        }
      case 'seen':
        {
          res = notification.seen_at != null
              ? formatDate(notification.seen_at!.toLocal())
              : 'منذ مدة';
          break;
        }
      case 'expired':
        {
          res = notification.expire_at != null
              ? formatDate(notification.expire_at!.toLocal())
              : 'منذ مدة';
          break;
        }
      default:
        {
          res = notification.created_at != null
              ? formatDate(notification.created_at!.toLocal())
              : 'منذ مدة';
        }
    }
    return res;
  }

  void handleNotificationTap(NotificationModel notification,int index) async {
    MyUsersApp_Provider userProviderTst = Provider.of<MyUsersApp_Provider>(context, listen: false);
    if(userProviderTst.userApp.id.toString().isEmpty){
      navigateGeustUserToLoginOrCreateAccount(context);
    }else {
      setState(() {
        loading = true;
        loadingIndex = index;
      });

      try {
        switch (notification.ActionType) {
          case 'like':
            break;
          case 'view':
            break;
          case 'message':
            String CoreId = notification.idObject.toString();
            await ToWhereListOrRoomFromIneerOurOuter(
                CoreId, notification.titleObject.toString());
            widget.MgSpecialLocalDataProvider
                .updateLocalNotificationModelSetSeen(
                notification.id.toString());
            break;
          case 'ask':
            String CoreId = notification.idObject.toString();
            final workshopOpened =
                await WorkshopAskNotificationService.tryOpenWorkshopAskForOwner(
              context,
              CoreId,
            );
            if (!workshopOpened) {
              final ownerOpened =
                  await WorkshopAskNotificationService.tryOpenAskThreadForQuestionOwner(
                context,
                CoreId,
              );
              if (!ownerOpened) {
                await ToWhereListOrRoomFromIneerOurOuter(CoreId);
              }
            }
            widget.MgSpecialLocalDataProvider
                .updateLocalNotificationModelSetSeen(
                notification.id.toString());
            break;
          case 'core_moderate':
            final coreId = notification.idObject.toString();
            if (coreId.isNotEmpty) {
              await Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => PostDetailsScreen(CoreId: coreId),
                ),
              );
            }
            widget.MgSpecialLocalDataProvider
                .updateLocalNotificationModelSetSeen(
                    notification.id.toString());
            break;
          default:
            widget.MgSpecialLocalDataProvider
                .updateLocalNotificationModelSetSeen(
                notification.id.toString());
        }
      } catch (e) {
        // Handle any errors here
      } finally {
        setState(() {
          loading = false;
          loadingIndex = -1;
        });
      }
    }

  }
  void DeleteOnceNotificationTap(NotificationModel notification,int index) async {
    GSpecialLocalDataProvider MgSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);//GSpecialLocalDataProvider MgSpecialLocalDataProvider;//deleteLocalNotificationModel
    MgSpecialLocalDataProvider.deleteLocalNotificationModel(notification.id.toString());
  }


  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: widget.listLocalNotificationModel.length, // Use the length of the list
      itemBuilder: (context, index) {
        // Get the current notification model from the list
        final notification = widget.listLocalNotificationModel[index];
   print('notification.sender_image');
   print( '${firebaseUploadPublicUrl(notification.sender_image.toString())}');
        print( '${notification.sender_name}');
        return Directionality(
          textDirection: TextDirection.ltr,
          child:
          Stack(
            children: [
              GestureDetector(
                onTap: () => handleNotificationTap(notification,index),
                child: Container(
                  height: 88,
                  width: MediaQuery.of(context).size.width,
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                  decoration: BoxDecoration(
                    color: notification.status.toString() == 'new'
                        ? const Color(0xFFE8F4FE)
                        : notification.status.toString() == 'seen'
                            ? Colors.white
                            : const Color(0xFFD7A27D),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      GestureDetector(
                        onTap: () async {
                          // Show confirmation dialog
                          final shouldDelete = await showDialog<bool>(
                            context: context,
                            builder: (BuildContext context) {
                              return AlertDialog(
                                title: Text('تأكيد الحذف'),
                                content: Text('هل تريد بالتأكيد حذف هذا الإشعار؟'),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.of(context).pop(false); // Cancel deletion
                                    },
                                    child: Text('لا'),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      Navigator.of(context).pop(true); // Confirm deletion
                                    },
                                    child: Text('نعم'),
                                  ),
                                ],
                              );
                            },
                          );

                          // If user confirmed, delete the notification
                          if (shouldDelete == true) {
                            DeleteOnceNotificationTap(notification, index);
                          }
                        },
                        child: Container(
                          height: 32,
                          width: 32,
                          margin: const EdgeInsets.only(bottom: 50),
                          child: const Icon(CupertinoIcons.ellipsis),
                        ),
                      ),

                      Expanded(
                        child: Container(
                          alignment: Alignment.centerRight,
                          margin: const EdgeInsets.only(top: 10),
                          // width: MediaQuery.of(context).size.width * 0.72,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              ExpandableText(
                                text:notification.title
                                    .toString(), // Use the notification's title
                                numberLine: 1,
                                textDirection: TextDirection.rtl,
                              ),
                              Text(
                                showDate(
                                    notification), // Use the notification's timestamp
                                textDirection: TextDirection.rtl,
                              ),
                            ],
                          ),
                        ),
                      ),
                      Container(
                        width: 64,
                        child: CircleAvatar(
                          backgroundColor: Colors.black,
                          backgroundImage: NetworkImage(
                            '${firebaseUploadPublicUrl(notification.sender_image.toString())}', // Ensure 'url' or relevant property is used correctly here.
                            headers: {
                              'Content-Type': 'application/json; charset=UTF-8',
                              'x-auth-token': widget.token.toString(),
                            },
                          ),
                          radius: 28,
                        ),
                      ),

                    ],
                  ),
                ),
              ),
              if (loading && index==loadingIndex)
                Positioned(
                  top: 0,
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Center(
                  child: CircularProgressIndicator(), // Show loader while loading is true
                ),)
            ],
          ),
        );
      },
    );
  }
}

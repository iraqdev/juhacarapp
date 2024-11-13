import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/model/userapp.dart';
import 'package:juhacar/pages/aaaMapPage/Add_Ask_juha/AskJuhaItemAI/ExpandableText.dart';
import 'package:juhacar/pages/aaaMapPage/message/toWhere.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:provider/provider.dart';
import 'package:juhacar/provider/JuhaDataProvider.dart';
import 'package:juhacar/model/juhacarModels/ConversationsModel.dart';
import 'package:juhacar/provider/GConversationsProvider.dart';
import 'package:intl/intl.dart' as intelM;
class MainConversationCenter extends StatefulWidget {
  const MainConversationCenter({super.key});

  @override
  State<MainConversationCenter> createState() => _MainConversationCenterState();
}

class _MainConversationCenterState extends State<MainConversationCenter> {
  
  String MyUserId = ""; // Replace with the actual user ID
late MyUsersApp_Provider myUsersApp_Provider;
String token='';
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

  // String showDate(ConversationsModel conversationsModel) {
  //
  //   String res = '';
  //   switch (conversationsModel.status) {
  //     case 'new':
  //       {
  //         res = conversationsModel.created_at != null
  //             ? formatDate(conversationsModel.created_at!.toLocal())
  //             : 'منذ مدة';
  //         break;
  //       }
  //     case 'seen':
  //       {
  //         res = conversationsModel.seen_at != null
  //             ? formatDate(conversationsModel.seen_at!.toLocal())
  //             : 'منذ مدة';
  //         break;
  //       }
  //     case 'expired':
  //       {
  //         res = conversationsModel.expire_at != null
  //             ? formatDate(conversationsModel.expire_at!.toLocal())
  //             : 'منذ مدة';
  //         break;
  //       }
  //     default:
  //       {
  //         res = conversationsModel.created_at != null
  //             ? formatDate(conversationsModel.created_at!.toLocal())
  //             : 'منذ مدة';
  //       }
  //   }
  //   return res;
  // }

  Future<void> handleNotificationTap(ConversationsModel conversationsModel,int index) async {
    setState(() {
      loading = true;
      loadingIndex=index;
    });

    try {
      switch (conversationsModel.FromCoreOrAsk) {

        case 'core':
          String CoreId = conversationsModel.CoreId.toString();
          await ToWhereListOrRoomFromIneerOurOuter(CoreId,conversationsModel.id.toString());
          // widget.MgSpecialLocalDataProvider.updateLocalNotificationModelSetSeen(notification.id.toString());
          break;
        case 'ask':
          String CoreId = conversationsModel.CoreId.toString();
          await ToWhereListOrRoomFromIneerOurOuter(CoreId);
          // widget.MgSpecialLocalDataProvider.updateLocalNotificationModelSetSeen(notification.id.toString());
          break;
      default :
          String CoreId = conversationsModel.CoreId.toString();
          await ToWhereListOrRoomFromIneerOurOuter(CoreId);
          // widget.MgSpecialLocalDataProvider.updateLocalNotificationModelSetSeen(notification.id.toString());
          break;

      }
    } catch (e) {
      // Handle any errors here
    } finally {
      setState(() {
        loading = false;
        loadingIndex=-1;
      });
    }
  }
  String getCoreOrAskReadable(String coreOrAsk) {
    switch (coreOrAsk) {
      case 'core':
        return 'منشور'; // For 'core'
      case 'ask':
        return 'سؤال'; // For 'ask'
      default :
        return 'ريلييز'; // For 'reels'
    }
  }
  String getRoleReadable(String otherRole) {
    switch (otherRole) {
      case 'user':
        return 'مستخدم'; // For 'core'
      case 'store':
        return 'متجر'; // For 'ask'
      default :
        return 'ادمن'; // For 'reels'
    }
  }
  Widget buildTag(String text,int typeColor) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: typeColor == 1? Colors.blueAccent.withOpacity(0.2):Colors.black.withOpacity(0.1) , // Background color for the tag
        borderRadius: BorderRadius.circular(12), // Rounded corners
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 10,
          color:typeColor == 1? Colors.blue:Colors.black, // Text color for the tag
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
    token=myUsersApp_Provider.userApp.token.toString();
    MyUserId= myUsersApp_Provider.userApp.id.toString();
    
    Future.microtask(() {
      Provider.of<GConversationsProvider>(context, listen: false).InitGetLocalConversationsModel(context, MyUserId);
    });
  }

  void _deleteConversation(String id) {
    Provider.of<GConversationsProvider>(context, listen: false).deleteLocalConversationModel(id, context, MyUserId);
  }

  void _pinConversation(ConversationsModel conversation) {
    conversation.pinned = !(conversation.pinned ?? false);
    Provider.of<GConversationsProvider>(context, listen: false).updateLocalConversationModel(conversation, context, MyUserId);
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          automaticallyImplyLeading: false,
          title: Text('المحادثات'),
          leading: IconButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            icon: Icon(Icons.arrow_back_rounded),
          ),
        ),
        body: Consumer<GConversationsProvider>(
          builder: (context, provider, child) {
            if (provider.isLoading) {
              return Center(child: CircularProgressIndicator());
            }
            if (provider.listLocalConversationsModel.isEmpty) {
              return Center(child:Column(children: [
                SvgPicture.asset(ImageLinksConstant.empty_open_mailbox,),
                SvgPicture.asset(ImageLinksConstant.empty_txt_msg,)
              ],));
            }
            //  // empty_open_mailbox.svg
            //   // empty_txt_msg.svg
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: TextField(
                    onChanged: (value) {
                      // Implement search functionality here
                    },
                    decoration: InputDecoration(
                      hintText: 'البحث في المحادثات',
                      suffixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: provider.listLocalConversationsModel.length,
                    itemBuilder: (context, index) {

                      final conversation = provider.listLocalConversationsModel[index];
                      UserApp otherUserApp = conversation.WhoInConverstion!.firstWhere((test)=>test.id.toString() != MyUserId.toString(),orElse: ()=>UserApp.fromMap(UserApp.staticToJsonID()));
                      Map<String,dynamic>? otherURLAvatar =otherUserApp.role=='store'?otherUserApp.StoreUrlLogo:otherUserApp.urlImageAvatar; if(otherURLAvatar==null){otherURLAvatar={};};
                      print('otherURLAvatar');
                      print(otherURLAvatar['filename']);
                      String otherName =otherUserApp.role=='store'?otherUserApp.StoreName.toString():otherUserApp.NameUser.toString();
                      String otherID =otherUserApp.id.toString();
                      String otherRole =otherUserApp.role.toString();
                      String CoreOrAsk = conversation.FromCoreOrAsk.toString();
                      String conversationTitle = conversation.ConversationName.toString();
                      DateTime? conversationDate =conversation.DateCreated;


                      return Dismissible(
                        key: UniqueKey(),
                        background:
                        Container(
                          color: Colors.blue,
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.symmetric(horizontal: 20.0),
                          child: Icon(
                            Icons.push_pin,
                            color: Colors.white,
                          ),
                        ),
                        secondaryBackground:
                        Container(
                          color: Colors.red,
                          alignment: Alignment.centerLeft,
                          padding: const EdgeInsets.symmetric(horizontal: 20.0),
                          child: Icon(
                            Icons.delete,
                            color: Colors.white,
                          ),
                        ),
                        confirmDismiss: (direction) async {
                          if (direction == DismissDirection.endToStart) {
                            final bool confirm = await showDialog(
                              context: context,
                              builder: (context) {
                                return AlertDialog(
                                  title: Text('تأكيد الحذف'),
                                  content: Text('هل تريد حقًا حذف هذه المحادثة؟'),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.of(context).pop(false),
                                      child: Text('إلغاء'),
                                    ),
                                    TextButton(
                                      onPressed: () => Navigator.of(context).pop(true),
                                      child: Text('حذف'),
                                    ),
                                  ],
                                );
                              },
                            );
                            return confirm;
                          } else if (direction == DismissDirection.startToEnd) {
                            _pinConversation(conversation);
                            return false;
                          }
                          return false;
                        },
                        onDismissed: (direction) {
                          if (direction == DismissDirection.endToStart) {
                            _deleteConversation(conversation.id!);
                          }
                        },
                        child:
                        ListTile(
                          contentPadding: EdgeInsets.only(right: 16,left: 16),
                          leading: CircleAvatar(
                            backgroundImage: NetworkImage('$imageload${otherURLAvatar["filename"]}',
                              headers: {
                                'Content-Type': 'application/json; charset=UTF-8',
                                'x-auth-token': token.toString(),
                              },
                            ),
                          ),
                          title:
                          loading && loadingIndex == index
                              ? Center(
                            child: SizedBox(
                              height: 50,
                              width: 50,
                              child: CircularProgressIndicator(),
                            ),
                          )
                              :
                          Row(

                            children: [
                              Text(otherName,style: TextStyle(fontWeight: FontWeight.bold),),
                              if (conversation.pinned == true) ...[
                                SizedBox(width: 8),
                                Icon(
                                  Icons.push_pin,
                                  size: 16,
                                  color: Colors.blue,
                                ),
                              ],
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                child: buildTag(getRoleReadable(otherRole),2),
                              ),
                            ],
                          ),
                          subtitle:
                          loading && loadingIndex == index
                              ? SizedBox.shrink() // Hide subtitle when loading
                              :
                          ExpandableText(text:conversationTitle ?? ''),

                          trailing:
                          loading && loadingIndex == index
                              ? SizedBox.shrink() // Hide trailing when loading
                              :
                          Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(bottom: 8.0),
                                child: buildTag(getCoreOrAskReadable(CoreOrAsk),1),
                              ),
                              Text(

                                  conversation.DateCreated != null
                                  ? formatDate(conversation.DateCreated!.toLocal())
                            : 'منذ مدة'
                              ,style: TextStyle(fontSize: 10),),
                            ],
                          ),
                          onTap: ()async {
                            // Navigate to detailed conversation page or any other action
                            await handleNotificationTap(conversation,index);
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

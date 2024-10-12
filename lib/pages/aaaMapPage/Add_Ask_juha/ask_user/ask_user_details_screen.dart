import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';


class AskUserDetailsScreen extends StatefulWidget {
  const AskUserDetailsScreen({Key? key}) : super(key: key);

  @override
  State<AskUserDetailsScreen> createState() => _AskUserDetailsScreenState();
}

class _AskUserDetailsScreenState extends State<AskUserDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsConstant.background,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: ColorsConstant.background,
        elevation: 0.5,
        actions: [
          const Text(
            "محادثات الزبائن",
            style: TextStyle(
                color: Colors.black, fontSize: 26, fontWeight: FontWeight.bold),
          ),
          IconButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            icon: const Icon(
              Icons.arrow_forward,
              size: 30,
            ),
            color: Colors.black,
          ),
        ],
      ),
      body: Column(
        children:  const [QuestionContainer(), MyDivider(), ChatUsersRoom()],
      ),
    );
  }
}
class MyDivider extends StatelessWidget {
  const MyDivider({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: const [
          Expanded(
            child: Divider(
              thickness: 1,
            ),
          ),
          SizedBox(
            width: 20,
          ),
          Text(
            "كل الردود (20)",
            style: TextStyle(
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}

class ChatUsersRoom extends StatelessWidget {
  const ChatUsersRoom({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
        child: ListView.builder(
          shrinkWrap: true,
          itemBuilder: (context, index) {
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              height: 106,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border:
                  Border.all(color: ColorsConstant.graniteGray2, width: 0.5)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(CupertinoIcons.ellipsis_vertical),
                          Text("منذ 10 ايام",textDirection: TextDirection.rtl,style: TextStyle(fontSize: 12,color: ColorsConstant.graniteGray2),),
                        ],
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: const [
                          Text(
                            "متجر",textDirection: TextDirection.rtl,style: TextStyle(color: Colors.orange),),
                          SizedBox(width: 10,),
                          Text("احمد البغدادي",textDirection: TextDirection.rtl,style: TextStyle(color: Colors.black),),
                          SizedBox(width: 10,),
                          CircleAvatar(
                            backgroundColor: Colors.black,
                            backgroundImage: NetworkImage(
                                "https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1"),
                            radius: 20,

                          ),
                        ],
                      ),

                    ],
                  ),
                  InkWell(
                    onTap: (){
                      Navigator.of(context).pushNamed('/AskJuhaUserChatScreen');
                    },
                    child: Container(
                      alignment: Alignment.centerRight,
                      child:   const Text(
                        "يرجى مراجعتنا",textDirection: TextDirection.rtl,style: TextStyle(color: Colors.black,fontSize: 16),),
                    ),
                  )
                ],
              ),
            );
          },
        ));
  }
}

class QuestionContainer extends StatelessWidget {
  const QuestionContainer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,
      margin:
      const EdgeInsets.symmetric(horizontal: 18, vertical: 16),

      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
                blurRadius: 24,
                offset: const Offset(1,6),
                color: Colors.black.withOpacity(0.1)
            )
          ]
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,crossAxisAlignment: CrossAxisAlignment.end,
        children:   [

          Container(margin: const EdgeInsets.all(5),child:    Row(
            mainAxisAlignment:
            MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.more_vert)),
                  const SizedBox(
                    width: 2,
                  ),
                  const Text(
                    "منذ 9 أيام",
                    style: TextStyle(
                        color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: const [
                  Text(
                    "الناشر الأصلي",
                    style: TextStyle(color: Colors.orange),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Text("ضياء الدين"),
                  SizedBox(
                    width: 10,
                  ),
                  CircleAvatar(
                    backgroundColor: Colors.black,
                    backgroundImage: NetworkImage(
                        "https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1"),
                    radius: 20,
                  ),
                ],
              ),
            ],
          ),
          ),
          Container(
            margin: const EdgeInsets.all(10),child:  const Text("لدي مشكلة في سيارتي",style: TextStyle(color: Colors.black,fontSize: 20),),),
          Container(
            margin: const EdgeInsets.all(10),child:  const Text("التفاصيل",style: TextStyle(color: Colors.black,fontSize: 16),),),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 10),child:  const Text("قسم مراكز الخدمات",style: TextStyle(color: Colors.blue,fontSize: 16),),),
          Container(
            margin: const EdgeInsets.all(10),child:  const Text(" نوع السيارة كيا - فئة فورتي  - موديل 2023",style: TextStyle(color: Colors.blue,fontSize: 16),),),


        ],
      ),
    );
  }
}

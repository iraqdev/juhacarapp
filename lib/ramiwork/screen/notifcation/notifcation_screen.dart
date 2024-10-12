import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({Key? key}) : super(key: key);

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _tabController = TabController(length: 2, initialIndex: 0, vsync: this);
    _tabController.addListener(_handleTabSelection);

 }
  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: 2,
        child: Scaffold(
            appBar: AppBar(
                backgroundColor: ColorsConstant.background,
                elevation: 0.5,
                actions: [
                  const Text(
                    "الاشعارات",
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 26,
                        fontWeight: FontWeight.bold),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.arrow_forward,
                      size: 30,
                    ),
                    color: Colors.black,
                  ),
                ],
                bottom: TabBar(
                  controller: _tabController,
                  isScrollable: true,
                  onTap: (index) {
                    setState(() {});
                  },
                  indicatorSize: TabBarIndicatorSize.label,
                  padding: EdgeInsets.only(
                      left: MediaQuery.of(context).size.width * 0.5),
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
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          alignment: Alignment.topCenter,
                          width: 15,
                          height: 24,
                          decoration: const BoxDecoration(
                              color: Colors.red, shape: BoxShape.circle),
                          child: const Text(
                            "9",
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
                    )
                  ],
                )),
            backgroundColor: ColorsConstant.background,
            body: TabBarView(

              controller: _tabController,
              physics: const NeverScrollableScrollPhysics(),
              children: const [
                NotificationListView(),
                NotificationListView(),

              ],
            )));
  }


  _handleTabSelection() {
    if (_tabController.indexIsChanging) {
      setState((){});
    }
  }
}
class NotificationListView extends StatelessWidget {
  const NotificationListView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemBuilder: (context, index) {
        return Container(
          height: 88,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          decoration:   BoxDecoration(
            color: (index%2==0)?const Color(0xFFE8F4FE):Colors.white,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(

                margin: const EdgeInsets.only(bottom: 50),
                child:  const Icon(CupertinoIcons.ellipsis),
              ),
              Container(
                alignment: Alignment.centerRight,
                margin: const EdgeInsets.only(top: 10),
                width: MediaQuery.of(context).size.width*0.72,
                child:    Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: const [
                    Text(
                      "علي احمد قام بنشر سيارة للبيع على صفحته الشخصية",textDirection: TextDirection.rtl,),
                    Text("16 ابريل في 10:15 مساءاً",textDirection: TextDirection.rtl,),
                  ],
                ),
              ),
              const CircleAvatar(
                backgroundColor: Colors.black,
                backgroundImage: NetworkImage(
                    "https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1"),
                radius: 28,
              ),
            ],
          ),
        );
      },
    );
  }

}


import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_svg/svg.dart';
import 'package:juhacar/MyToFromServer/addQuery.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/model/juhacarModels/StoresModel.dart';
import 'package:juhacar/pages/aaaMapPage/ProfileStoreOrUserDir/MainProfileStoreOrUser.dart';
import 'package:juhacar/provider/GStoreListManagement.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:juhacar/ramiwork/provider/markets/markets_provider.dart';
import 'package:juhacar/responsive.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:provider/provider.dart';

import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';


class BOStoresScreen extends StatefulWidget {
  const BOStoresScreen({Key? key}) : super(key: key);

  @override
  State<BOStoresScreen> createState() => _BOStoresScreenState();
}

class _BOStoresScreenState extends State<BOStoresScreen> {

  bool isKeyboardOpen = false;
  String _selectedStore = '';
  bool _isLoading = false;
  late MyUsersApp_Provider myUsersApp_Provider;
  GStoreListManagement_provider _gStoreListManagement = GStoreListManagement_provider();
  String token='';
  String dateTimeKey = DateTime.now().millisecondsSinceEpoch.toString();

  @override
  void initState() {
    super.initState();
    myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
    token = myUsersApp_Provider.userApp.token.toString();


    var keyboardVisibilityController = KeyboardVisibilityController();
    // Subscribe to keyboard visibility changes
    keyboardVisibilityController.onChange.listen((bool visible) {
      setState(() {
        isKeyboardOpen = visible;
      });
    });
    // Delay the getLikeData call until after the first build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getLikeData('');
    });
  }


  getLikeData(String textSearch){
          if (textSearch.isNotEmpty) {
        SearchDynModel sdm = addToTextExpr(
          nameF: StoresModel.TitleStoreFN(), // Filter by store title
          typeF: 'string',
          haveRange: false,
          opr1: 'SIMILARITY', // Use LIKE operator to find matching titles
          valueF1: '$textSearch', // Match any store title containing the search text
          opr2: '',
          valueF2: '',
        );
//SIMILARITY
            //opr1: 'LIKE', // Use LIKE operator to find matching titles
            //           valueF1: '%$textSearch%',
        _gStoreListManagement.getData(context, "", false, "", [sdm], [], [], 'ASC');
      }else{
            _gStoreListManagement.getData(context, "", false, "", [], [], [], 'ASC');
          }

  }

  //  // Use the GStoreListManagement_provider provider to fetch stores
  //     _gStoreListManagement.getData(context, "", false, "", [], [], [], 'ASC');
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        SearchMarketsWidget(onSearch: getLikeData),
        // FeaturedStores(),
        // MarketsTabBar(),
        // Use Consumer to listen to GStoreListManagement_provider changes
        Consumer<GStoreListManagement_provider>(
          builder: (context, storeListManager, child) {
            if (storeListManager.isLoading) {
              return const CircularProgressIndicator();
            }

            return ItemGroupListView(
              key: ValueKey(dateTimeKey),
              token: token,
              storesList: storeListManager.localDataStoresModel,
            );
          },
        ),
      ],
    );
  }
}




class SearchMarketsWidget extends StatefulWidget {
  final Function(String)? onSearch; // Add a callback function for search

  const SearchMarketsWidget({Key? key, this.onSearch}) : super(key: key);

  @override
  _SearchMarketsWidgetState createState() => _SearchMarketsWidgetState();
}

class _SearchMarketsWidgetState extends State<SearchMarketsWidget> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 18),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Container(
          height: 44,
          margin: const EdgeInsets.only(top: 10),
          decoration: BoxDecoration(
            border: Border.all(color: ColorsConstant.graniteGray2, width: 0.5),
            borderRadius: BorderRadius.circular(70),
            color: Colors.white,
          ),
          child: TextFormField(
            controller: _searchController, // Link the controller to the text field
            decoration: InputDecoration(
              enabled: true,
              border: InputBorder.none,
              hintText: 'البحث في المتجر',
              hintStyle: TextStyle(color: ColorsConstant.graniteGray2),
              contentPadding: const EdgeInsets.symmetric(vertical: 8),
              prefixIcon: Container(
                padding: const EdgeInsets.all(10),
                child: SvgPicture.asset(ImageLinksConstant.storeIcon, fit: BoxFit.fitHeight),
              ),
              suffixIcon: GestureDetector(
                onTap: () {
                  String searchText = _searchController.text.trim();
                  if (widget.onSearch != null) {
                    widget.onSearch!(searchText); // Call the callback function
                  }
                },
                child: Container(
                  padding: const EdgeInsets.all(10),
                  child: SvgPicture.asset(ImageLinksConstant.searchIcon, fit: BoxFit.fitHeight),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}



class FeaturedStores extends StatelessWidget {
  const FeaturedStores({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                alignment: Alignment.center,
                width: 60,
                height: 28,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                    color: const Color(0xFFFCBF49).withOpacity(0.25)),
                child: const Text(
                  "766",
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      height: 1.5,
                      color: Color(0xFFFCBF49)),
                ),
              ),
              const SizedBox(
                width: 20,
              ),
              const Text(
                "المتاجر المميزة",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        SizedBox(
            height: 236,
            child: ListView.builder(
              reverse: true,
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return Container(
                  height: 195,
                  width: 175,
                  margin: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                        color: ColorsConstant.graniteGray4, width: 1.2),
                  ),
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.only(
                            topRight: Radius.circular(8),
                            topLeft: Radius.circular(8)),
                        child: Image.network(
                            'https://www.topgear.com/sites/default/files/2022/07/6_0.jpg'),
                      ),
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 10),
                        alignment: Alignment.centerRight,
                        child: const Text(
                          "معارض الكرار",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 10),
                        alignment: Alignment.centerRight,
                        child: const Text(
                          " 190K عضو",
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.normal,
                              height: 1.6,
                              color: Colors.grey),
                        ),
                      ),
                      Container(
                        height: 36,
                        margin: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 10),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: ColorsConstant.blue,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Text(
                          "انضمام",
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              height: 1.6,
                              color: Colors.white),
                        ),
                      )
                    ],
                  ),
                );
              },
            )),
      ],
    );
  }
}

class MarketsTabBar extends StatelessWidget {
  const MarketsTabBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<MarketsProvider>(
      builder: (context, marketsProvider, child) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            GestureDetector(
              onTap: () {
                marketsProvider.changeTabBarMarkets(isForYou: true);
              },
              child: Container(
                height: 36,
                width: 100,
                margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: (marketsProvider.isForYou == true)
                      ? ColorsConstant.blueAccent
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(40),
                ),
                child: Text(
                  "مقترحة لك",
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      height: 1.6,
                      color: (marketsProvider.isForYou == true)
                          ? ColorsConstant.blue
                          : ColorsConstant.graniteGray),
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                marketsProvider.changeTabBarMarkets(isForYou: false);
              },
              child: Container(
                height: 36,
                width: 100,
                margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: (marketsProvider.isForYou == false)
                      ? ColorsConstant.blueAccent
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(40),
                ),
                child: Text(
                  "كل المتاجر",
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      height: 1.6,
                      color: (marketsProvider.isForYou == false)
                          ? ColorsConstant.blue
                          : ColorsConstant.graniteGray),
                ),
              ),
            )
          ],
        );
      },
    );
  }
}
class ItemGroupListView extends StatelessWidget {
  final String token;
  final List<StoresModel> storesList;

  ItemGroupListView({Key? key, required this.storesList, required this.token}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: !Responsive.isMobile(context)
          ? (MediaQuery.of(context).size.width / 3)
          : MediaQuery.of(context).size.width,
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: storesList.length,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: (){
              print('asd');
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => JuhaProfilePage(StoreIdOut: storesList[index].id.toString(), UserIdOut: '', typeObjectComT: 'store',)), // Replace YourNextPage with the page you want to navigate to
              );
            },
            child: Card(
              elevation: 5,
              shadowColor: Colors.black26,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  gradient: LinearGradient(
                    colors: [
                      Colors.white,
                      Colors.grey[100]!,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child:
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(

                            children: [

                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: SizedBox(
                                    height:20,
                                    width: 20,
                                    child: Image.asset('assets/icons/crownslore.png')),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [

                        Padding(
                          padding: const EdgeInsets.only(top: 8.0),
                          child: Text(
                            storesList[index].TitleStore.toString(),
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: ColorsConstant.blue,
                            ),
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          "${storesList[index].DepartmentActive.toString()} . ${storesList[index].StoreGovernorate.toString()}",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 5),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              "(234)",
                              textDirection: TextDirection.rtl,
                              style: TextStyle(
                                color: ColorsConstant.graniteGray2,
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(width: 5),
                            RatingBar.builder(
                              initialRating: 4.5,
                              minRating: 1,
                              direction: Axis.horizontal,
                              allowHalfRating: true,
                              itemCount: 5,
                              itemSize: 20,
                              itemPadding: const EdgeInsets.symmetric(horizontal: 1.0),
                              unratedColor: ColorsConstant.graniteGray3,
                              ignoreGestures: true,
                              itemBuilder: (context, _) => Icon(
                                Icons.star,
                                color: ColorsConstant.yellow,
                              ),
                              onRatingUpdate: (rating) {},
                            ),
                            const SizedBox(width: 5),



                          ],
                        ),
                        // const SizedBox(height: 5),
                        // Text(
                        //   "${storesList[index].StoreGovernorate.toString()} . الاعلانات (200)",
                        //   style: TextStyle(
                        //     fontSize: 14,
                        //     color: Colors.grey[600],
                        //   ),
                        // ),
                        // const SizedBox(height: 2),
                        // Text(
                        //   "الأعضاء (1.060)",
                        //   style: TextStyle(
                        //     fontSize: 14,
                        //     color: Colors.grey[600],
                        //   ),
                        // ),
                      ],
                    ),

                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        height: 80,
                        width: 80,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black26,
                              blurRadius: 8,
                              offset: Offset(2, 2),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child:
                          Image.network(

                            '$imageload${storesList[index].StroeLogoImg!.filename.toString()}',
                            loadingBuilder: (BuildContext context, Widget child,
                                ImageChunkEvent? loadingProgress) {
                              if (loadingProgress == null) {
                                return child;
                              }
                              return Center(
                                child: CircularProgressIndicator(
                                  value: loadingProgress.expectedTotalBytes != null
                                      ? loadingProgress.cumulativeBytesLoaded /
                                      loadingProgress.expectedTotalBytes!
                                      : null,
                                ),
                              );
                            },
                            fit: BoxFit.cover,
                            errorBuilder: (context, exception, stackTrack) => Icon(
                              Icons.error,
                              size: 32,
                            ),
                            // height: 114,
                            height:80,
                            width: 80,
                            // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
                            headers: {
                              'Content-Type': 'application/json; charset=UTF-8',
                              'x-auth-token': token.toString(),
                            },
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
// class ItemGroupListView extends StatelessWidget {
//   final List<StoresModel> storesList;
//   final String token;
//   ItemGroupListView({Key? key, required this.storesList, required this.token}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       width: !Responsive.isMobile(context)
//           ? (MediaQuery.of(context).size.width / 3)
//           : MediaQuery.of(context).size.width,
//       child: ListView.builder(
//         shrinkWrap: true,
//         itemCount: storesList.length,
//         physics: const NeverScrollableScrollPhysics(),
//         itemBuilder: (context, index) {
//           return Card(
//             elevation: 5,
//             shadowColor: Colors.black26,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(15),
//             ),
//             margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//             child: Container(
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(15),
//                 gradient: LinearGradient(
//                   colors: [
//                     Colors.white,
//                     Colors.grey[100]!,
//                   ],
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                 ),
//               ),
//               child: Column(
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.all(8.0),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       children: [
//                         Column(
//                           mainAxisAlignment: MainAxisAlignment.start,
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                            SizedBox(
//                            height:20,
//                                width: 20,
//                                child: Image.asset('assets/icons/crownslore.png')),
//                             SizedBox(height: MediaQuery.of(context).size.height * 0.02),
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               crossAxisAlignment: CrossAxisAlignment.center,
//                               children: [
//                                 RatingBar.builder(
//                                   initialRating: 4.5,
//                                   minRating: 1,
//                                   direction: Axis.horizontal,
//                                   allowHalfRating: true,
//                                   itemCount: 5,
//                                   itemSize: 20,
//                                   itemPadding: const EdgeInsets.symmetric(horizontal: 1.0),
//                                   unratedColor: ColorsConstant.graniteGray3,
//                                   ignoreGestures: true,
//                                   itemBuilder: (context, _) => Icon(
//                                     Icons.star,
//                                     color: ColorsConstant.yellow,
//                                   ),
//                                   onRatingUpdate: (rating) {},
//                                 ),
//                                 const SizedBox(width: 5),
//                                 Text(
//                                   "(234)",
//                                   textDirection: TextDirection.rtl,
//                                   style: TextStyle(
//                                     color: ColorsConstant.graniteGray2,
//                                     fontSize: 14,
//                                     fontWeight: FontWeight.w500,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                         Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           crossAxisAlignment: CrossAxisAlignment.end,
//                           children: [
//                             Text(
//                               storesList[index].TitleStore.toString(),
//                               style: TextStyle(
//                                 fontWeight: FontWeight.bold,
//                                 fontSize: 18,
//                                 color: ColorsConstant.blue,
//                               ),
//                             ),
//                             const SizedBox(height: 5),
//                             Text(
//                               "${storesList[index].DepartmentActive.toString()} . ${storesList[index].StoreGovernorate.toString()}",
//                               style: TextStyle(
//                                 fontSize: 14,
//                                 color: Colors.grey[600],
//                               ),
//                             ),
//                             // const SizedBox(height: 5),
//                             // Text(
//                             //   "${storesList[index].StoreGovernorate.toString()} . الاعلانات (200)",
//                             //   style: TextStyle(
//                             //     fontSize: 14,
//                             //     color: Colors.grey[600],
//                             //   ),
//                             // ),
//                             // const SizedBox(height: 2),
//                             // Text(
//                             //   "الأعضاء (1.060)",
//                             //   style: TextStyle(
//                             //     fontSize: 14,
//                             //     color: Colors.grey[600],
//                             //   ),
//                             // ),
//                           ],
//                         ),
//                         Container(
//                           height: 80,
//                           width: 80,
//                           decoration: BoxDecoration(
//                             color: Colors.grey[300],
//                             borderRadius: BorderRadius.circular(10),
//                             boxShadow: [
//                               BoxShadow(
//                                 color: Colors.black26,
//                                 blurRadius: 8,
//                                 offset: Offset(2, 2),
//                               ),
//                             ],
//                           ),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(10),
//                             child:          Image.network(
//
//                               '$imageload${storesList[index].StroeLogoImg!.filename.toString()}',
//                               loadingBuilder: (BuildContext context, Widget child,
//                                   ImageChunkEvent? loadingProgress) {
//                                 if (loadingProgress == null) {
//                                   return child;
//                                 }
//                                 return Center(
//                                   child: CircularProgressIndicator(
//                                     value: loadingProgress.expectedTotalBytes != null
//                                         ? loadingProgress.cumulativeBytesLoaded /
//                                         loadingProgress.expectedTotalBytes!
//                                         : null,
//                                   ),
//                                 );
//                               },
//                               fit: BoxFit.cover,
//                               errorBuilder: (context, exception, stackTrack) => Icon(
//                                 Icons.error,
//                                 size: 32,
//                               ),
//                               // height: 114,
//                               height:80,
//                               width: 80,
//                               // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
//                               headers: {
//                                 'Content-Type': 'application/json; charset=UTF-8',
//                                 'x-auth-token': token.toString(),
//                               },
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 20.0),
//                     child: Container(
//                       height: 40,
//                       alignment: Alignment.center,
//                       width: double.infinity,
//                       margin: EdgeInsets.symmetric(vertical: 10),
//                       decoration: BoxDecoration(
//                         color: ColorsConstant.blue,
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       child: const Text(
//                         'معاينة',
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontWeight: FontWeight.bold,
//                           fontSize: 16,
//                         ),
//                       ),
//                     ),
//                   ),
//
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

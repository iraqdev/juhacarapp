import 'package:juhacar/MyToFromServer/auth_service.dart';
import 'package:juhacar/SocketServices/socket.dart';
import 'package:juhacar/constants.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/provider/IndexSideMenuWeb_provider.dart';
import 'package:juhacar/provider/MenuProController.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/responsive.dart';
import 'package:juhacar/styles.dart';
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

class HeaderCBI extends StatelessWidget {
  HeaderCBI({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final providerIndexMainMenu =
        Provider.of<IndexSideMenuWebProvider>(context, listen: false);
    final myUsersAppProvider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    // final generalProviderprovider = Provider.of<GeneralProvider_provider>(context, listen: false);
    final authService = new AuthService();
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: defaultPadding * 0.75),
        child: Container(
          height: 50,
          // padding: EdgeInsets.all(defaultPadding ),
          // margin: EdgeInsets.symmetric(horizontal: defaultPadding / 2),
          decoration: BoxDecoration(
            color: Styles.defaultLightWhiteColor,
            borderRadius: const BorderRadius.all(Radius.circular(10)),
          ),
          child: Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: defaultPadding * 0.75),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                //         if (!Responsive.isDesktop(context))
                //           IconButton(
                //             icon: Icon(Icons.menu),
                //             onPressed: context.read<NewMenuController>().controlMenu,
                //           ),
                if (!Responsive.isDesktop(context))
                  InkWell(
                    onTap: () {
                      context.read<MenuProController>().controlMenu();
                    },
                    child: SizedBox(
                        width: 32,
                        child: Image.asset("assets/toolsbi/drawerblack.png")),
                  ),

                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: InkWell(
                          onTap: () {
                            providerIndexMainMenu.setIndexMenu(100);
                          },
                          child: Container(
                            width: 250,
                            height: 40,
                            // padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                            decoration: ShapeDecoration(
                              shape: RoundedRectangleBorder(
                                side: BorderSide(
                                    width: 0.50, color: Color(0xFF7D7D7E)),
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: Row(
                              // mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 4.0, vertical: 4),
                                    child: Container(
                                      width: 24,
                                      height: 24,
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                            color: Colors.blue, width: 3),
                                        shape: BoxShape.circle,
                                        image: DecorationImage(
                                          fit: BoxFit.fill,
                                          image: myUsersAppProvider
                                                      .userApp.urlImageAvatar !=
                                                  null
                                              ? Image.network(
                                                  //userApp.urlImageAvatar!['filename'].toString()
                                                  // '${firebaseUploadPublicUrl("thumbnail"+cart.userApp.urlImageAvatar!['filename'].toString())}',
                                                  '${firebaseUploadPublicUrl(myUsersAppProvider.userApp.urlImageAvatar!['filename'].toString())}',
                                                  loadingBuilder:
                                                      (BuildContext context,
                                                          Widget child,
                                                          ImageChunkEvent?
                                                              loadingProgress) {
                                                    if (loadingProgress ==
                                                        null) {
                                                      return child;
                                                    }
                                                    return Center(
                                                      child:
                                                          CircularProgressIndicator(
                                                        value: loadingProgress
                                                                    .expectedTotalBytes !=
                                                                null
                                                            ? loadingProgress
                                                                    .cumulativeBytesLoaded /
                                                                loadingProgress
                                                                    .expectedTotalBytes!
                                                            : null,
                                                      ),
                                                    );
                                                  },
                                                  fit: BoxFit.fitHeight,
                                                  errorBuilder: (context,
                                                          exception,
                                                          stackTrack) =>
                                                      Icon(
                                                    Icons.error,
                                                    size: 32,
                                                  ),
                                                  height: 114,
                                                  width: 114,
                                                  // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
                                                  headers: {
                                                    'Content-Type':
                                                        'application/json; charset=UTF-8',
                                                    'x-auth-token':
                                                        myUsersAppProvider
                                                            .userApp.token
                                                            .toString(),
                                                  },
                                                ).image
                                              : Image.asset(
                                                      "assets/icons/gallery.png")
                                                  .image,
                                        ),
                                      ),
                                    )),
                                Expanded(
                                  child: Text(
                                    '${myUsersAppProvider.userApp.NameUser.toString()} ',
                                    textAlign: TextAlign.right,
                                    style: TextStyle(
                                      color: Colors.black54,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                Consumer<SocketService>(
                                    builder: (context, cart, child) {
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 4.0, vertical: 4),
                                    child: Icon(
                                      Icons.circle,
                                      color: cart.serverStatus ==
                                              ServerStatus.Online
                                          ? Colors.green
                                          : Colors.red,
                                    ),
                                  );
                                })
                              ],
                            ),
                          ),
                        ),
                      ),
                      if (!Responsive.isMobile(context))
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: SizedBox(
                            width: 160,
                            height: 40,
                            child: ElevatedButton(
                                style: TextButton.styleFrom(
                                  backgroundColor:
                                      Styles.defaultLightWhiteColor,
                                  shape: RoundedRectangleBorder(
                                    side: BorderSide(
                                        width: 0.50, color: Color(0xFFB2B2B2)),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                onPressed: () {
                                  authService.logOut(context);
                                },
                                child: Row(
                                  children: [
                                    Image.asset(
                                      "assets/toolsbi/exitbutton.png",
                                      height: 16,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 4.0),
                                      child: Text(
                                        'تسجيل خروج',
                                        textAlign: TextAlign.right,
                                        style: TextStyle(
                                          color: Color(0xFF7D7D7E),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    )
                                  ],
                                )),
                          ),
                        ),
                    ],
                  ),
                ),

                // ProfileCard()
              ],
            ),
          ),
        ),
      ),
    );
  }
}



// class SearchField extends StatelessWidget {
//   const SearchField({
//     Key? key,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return TextField(
//       decoration: InputDecoration(
//         hintText: "Search",
//         fillColor: secondaryColor,
//         filled: true,
//         border: OutlineInputBorder(
//           borderSide: BorderSide.none,
//           borderRadius: const BorderRadius.all(Radius.circular(10)),
//         ),
//         suffixIcon: InkWell(
//           onTap: () {},
//           child: Container(
//             padding: EdgeInsets.all(defaultPadding * 0.75),
//             margin: EdgeInsets.symmetric(horizontal: defaultPadding / 2),
//             decoration: BoxDecoration(
//               color: primaryColor,
//               borderRadius: const BorderRadius.all(Radius.circular(10)),
//             ),
//             child:kIsWeb==true?Icon(Icons.search) :Image.asset("assets/toolsbi/searchRef.png"),
//           ),
//         ),
//       ),
//     );
//   }
// }
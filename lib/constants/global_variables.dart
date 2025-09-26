import 'package:flutter/material.dart';

import 'environment.dart';




//auth
String signupRoute='${Environment.apiUrl}/api/signupuserrole';
String myverifySignupRoute = '${Environment.apiUrl}/api/myverify';
String signinRoute='${Environment.apiUrl}/api/signin';
String changePasswordRoute='${Environment.apiUrl}/api/change-password';
String tokenIsValid= '${Environment.apiUrl}/tokenIsValid';
String UserDataRoute = '${Environment.apiUrl}/';
String delete_MyAccount='${Environment.apiUrl}/api/delete-myaccount';



//imageload
String imageload = '${Environment.apiUrl}/uploads/';


//imageupload
String uploadRoute='${Environment.apiUrl}/api/upload';
String uploadb4sRoute='${Environment.apiUrl}/api/uploadb4s';

//

//admin
String add_userApp='${Environment.apiUrl}/admin/add-userApp';
///be/admin/get-getuserdyn

//get-my-convrs

String get_getuserdynInit='${Environment.apiUrl}/admin/get-getuserdyninit';
String get_getuserdyn='${Environment.apiUrl}/admin/get-getuserdyn';
String get_getuserdynSearch='${Environment.apiUrl}/admin/get-getuserdynsearch';

String get_OnceuserApp='${Environment.apiUrl}/admin/get-onceuserApps';
String get_userApp='${Environment.apiUrl}/admin/get-userApps';
String update_userApp='${Environment.apiUrl}/admin/update-userApp';
String UpdateUserImageB64SDBColUserRoute='${Environment.apiUrl}/admin/update-avataruseruploadb4s';
String delete_userApp='${Environment.apiUrl}/admin/delete-userApp';
String resetPassword_userApp='${Environment.apiUrl}/admin/resetPassword_userApp';

//post
//getAnydocsDynInit
//getAnydocsDynSearch
//getAnydocsDyn
String getAnydocsDynInit='${Environment.apiUrl}/generic/get-anydocsdyninit';
String getAnydocsDynNextPrev='${Environment.apiUrl}/generic/get-anydocsdyninitnextprev';
String getCountDyinAnyCol='${Environment.apiUrl}/generic/get-getCountDyinAnyCol';
String getReelsQuery='${Environment.apiUrl}/generic/get-getReels';

// String getAnydocsDyn='${Environment.apiUrl}/generic/get-anydocsdyn';

String getDocs='${Environment.apiUrl}/generic/get-anydocs';
String getDoc='${Environment.apiUrl}/generic/get-anydoc';
String get_my_convrs='${Environment.apiUrl}/generic/get-my-convrs';

//add any doc
String addAnyDoc='${Environment.apiUrl}/generic/add-anydoc';
String addAnyDocWithRet='${Environment.apiUrl}/generic/add-anydocwithret';
//add list doc without list image
String addAnydocwithMany='${Environment.apiUrl}/generic/add-anydocwithMany';


String deleteDoc='${Environment.apiUrl}/generic/delete-anydoc';
//"/be/generic/delete-groupdoc"
String delete_groupdoc='${Environment.apiUrl}/generic/delete-groupdoc';
String deleteCondition='${Environment.apiUrl}/generic/deleteCondition';

String updateDoc='${Environment.apiUrl}/generic/update-anydoc';

String update_viewsCore='${Environment.apiUrl}/generic/update_views';

String QueryAddElements='${Environment.apiUrl}/generic/add-elements';
String QueryRemoveElements='${Environment.apiUrl}/generic/remove-elements';



String incViewCount='${Environment.apiUrl}/generic/update-viewcount';
String setReplaceOnceImage = '${Environment.apiUrl}/generic/set-replace-once-image';
String setAddListImage = '${Environment.apiUrl}/generic/set-add-list-image';
String addDocImage='${Environment.apiUrl}/generic/addDocImage-anydoc';
String deleteOnceImage='${Environment.apiUrl}/generic/delete-once-image';
String deleteListImageInList='${Environment.apiUrl}/generic/delete-list-image-in-list';

String MobiSender='${Environment.apiUrl}/mobiSend/sendmsg';
//String sendOTPtoDeleteUser ='${Environment.apiUrl}/api/sendoptdeleteUser';


class GlobalVariables {
  // COLORS
  static const appBarGradient = LinearGradient(
    colors: [
      Color.fromARGB(255, 29, 201, 192),
      Color.fromARGB(255, 125, 221, 216),
    ],
    stops: [0.5, 1.0],
  );

  static const secondaryColor = Color.fromRGBO(255, 153, 0, 1);
  static const backgroundColor = Colors.white;
  static const Color greyBackgroundCOlor = Color(0xffebecee);
  static var selectedNavBarColor = Colors.cyan[800]!;
  static const unselectedNavBarColor = Colors.black87;

  // STATIC IMAGES
  static const List<String> carouselImages = [
    'https://images-eu.ssl-images-amazon.com/images/G/31/img21/Wireless/WLA/TS/D37847648_Accessories_savingdays_Jan22_Cat_PC_1500.jpg',
    'https://images-eu.ssl-images-amazon.com/images/G/31/img2021/Vday/bwl/English.jpg',
    'https://images-eu.ssl-images-amazon.com/images/G/31/img22/Wireless/AdvantagePrime/BAU/14thJan/D37196025_IN_WL_AdvantageJustforPrime_Jan_Mob_ingress-banner_1242x450.jpg',
    'https://images-na.ssl-images-amazon.com/images/G/31/Symbol/2020/00NEW/1242_450Banners/PL31_copy._CB432483346_.jpg',
    'https://images-na.ssl-images-amazon.com/images/G/31/img21/shoes/September/SSW/pc-header._CB641971330_.jpg',
  ];

  static const List<Map<String, String>> categoryImages = [
    {
      'title': 'Mobiles',
      'image': 'assets/images/mobiles.jpeg',
    },
    {
      'title': 'Essentials',
      'image': 'assets/images/essentials.jpeg',
    },
    {
      'title': 'Appliances',
      'image': 'assets/images/appliances.jpeg',
    },
    {
      'title': 'Books',
      'image': 'assets/images/books.jpeg',
    },
    {
      'title': 'Fashion',
      'image': 'assets/images/fashion.jpeg',
    },
  ];
}

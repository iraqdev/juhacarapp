// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:intl/intl.dart';
//
// class YallaOrder {
//
//   YallaOrder(
//       [
//         this.documentID,
//         this.uidUser,
//         this.NameUser,
//         this.BirthDayUser,
//         this.EmailUser,
//         this.GenderUser,
//         this.MobileUser,
//
//         this.ForHowName,
//         this.ForHowMob,
//
//         //Request
// //الموقع الاول
//         this.AddressStartRequest,
//         this.LatLongStartRequest,
//
// //الموقع الثاني
//         this.AddressEndRequest,
//         this.LatLongEndRequest,
//
// //النطاق والمسافة المقدرة والمدةالمقدرة والكلفة المقدرة
//
//         this.OfficeID,
//         this.OfficeName,
//         this.regionName,
//         this.regionID,
//
//         this.distanceRequest,
//         this.durationRequest,
//         this.costRequest,
//         this.BookingNow,
//         this.TypeTripForHow,
//         this.TypeTrip,
//         this.dateTimeYallaOrder,
//         this.CreatedOrder,
//         this.StatusOrder,
//         //0- الغاء الرحلة كلياً ١- ارسال الطلب وانتظار الاستجابة
//         // ٢- عدم الموافقه من قبل سائق التكسي
//         // ٣-استجابة
//         // ٤- وصول السائق
//         //٥- انطلاق وبدايه
//         // ٦-توقف اثناء الرحلة
//         // ٧- وصول
//         // ٨ - دفع
//
//         //Suggestion
//         //Response
//
//         //Driver info
//         this.uidDriverSuggestion,
//         this.taxiIndexSuggestion,
//         this.CarNumberSuggestion,
//         this.CarModelSuggestion,
//         this.CarTypeSuggestion,
//         this.CarColorSuggestion,
//         this.TaxiTypeSuggestion,
//         this.TaxiTypeIDSuggestion,
//         this.rateDriverPublicSuggestion,
//         this.NameDriverSuggestion,
//         this.UrlImageDriverSuggestion,
//         this.MobileDriverSuggestion,
//
//         //Driver info Response
//         this.uidDriverResponse,
//         this.taxiIndexResponse,
//         this.CarNumberResponse,
//         this.CarModelResponse,
//         this.CarTypeResponse,
//         this.CarColorResponse,
//
//         this.TaxiTypeResponse,
//
//         this.rateDriverPublicResponse,
//         this.NameDriverResponse,
//         this.UrlImageDriverResponse,
//         this.MobileDriverResponse,
//
//         this.CancelStatus,  //سبب الالغاء
//         this.UIDcancel,  // id من قام باالالغاء
//         this.HowCancel,//من الغا
//         this.timeCancel,//وقت الالغاء
//         this.durationCancel,//الوقت ماخوذ للالغاء
//         this.causeCancel,// سبب الالغاء
//         this.taxCancel,//ضريبة الالغاء
//
//         this.ResponceTime,//وقت الاستجابة
//         this.locationResponseLatLong,//موقع الاستجابة
//
//         this.ArrivalTimeToUser,
//
//         //الموقع الاول السائق
//         this.AddressStartRespnce,
//         this.LatLongStartRespnce,
//
//
//         //وقت بدء الرحلة
//         this.timeBeginTrip,
//         this.durationWaitUserToBeginTrip,
//
//         //وقت انتهاء الرحلة
//         this.timeEndTrip,
//         this.TimeAllTrip,
//         this.distanceAllTrip,
//         //الموقع الوصول السائق
//         this.AddressEndRespnce,
//         this.LatLongEndRespnce,
//
//         //timeStopDuration
//         this.durationStopInTrip,
// //        this.listStoped,
//
//         this.Clarifying,//الكلفة النهائية
//         this.InWalt,
//         this.useWalt,
//         this.InGift,
//         this.useGift,
//         this.freeTrip,
//
//         this.PayMethod,
//         this.AmountGetting,
//         this.RemainingAmount,
//
//
//         this.Currency,
//         this.isPay,
//         this.issueDisc,
//         this.timePay,
//         this.transid_date,
//
//         this.ProgramRatio,
//         this.OfficeShare,
//         this.EPGPercentage,
//         this.EPGShare,
//
//         this.CaptinShare,
//         this.SettlementWasMade,
//         this.SettlementWasMadeDate,
//         this.billerid,
//         this.RRN,
//         this.CardNo,
//         this.feedbackStatus,
//         this.rateDriverFeedback,
//         this.feedbackNoti
//
//
//       ]
//       );
//
//   String documentID;
//   String uidUser;
//   String NameUser;
//   String BirthDayUser;
//   String EmailUser;
//   String GenderUser;
//   String MobileUser;
//
//
//   //Request
// //الموقع الاول
//   String AddressStartRequest;
//   GeoPoint LatLongStartRequest;
//
// //الموقع الثاني
//   String AddressEndRequest;
//   GeoPoint LatLongEndRequest;
//
//
//   String OfficeID;
//   String OfficeName;
//   String regionName;
//   String regionID;
//   double distanceRequest;
//   double durationRequest;
//   double costRequest;
//
//   int BookingNow;// نوع الحجز الان او لاحقاً
//   //1- الان
//   // 2- وسطي
//   // يتم تحديد الطلب وسطي من قبل الزبون وذلك لانه سيكون مستنفذ البحث عن المتوفرين فسيبحث عن مشغول لكنه متوفر للطلب لكن الطلب سيكون وسطي
//   // 3- لاحقاً
//
//   String ForHowName; //الرحلة لمن اسم
//   String ForHowMob; //الرحلة لمن رقم
//   int TypeTripForHow;// لنفس الزبون
//   //1- نفس الزبون
//   //٢-غير زبون
//   int TypeTrip;     // 1- معلومة النهاية ٢- غير محدد
//   DateTime dateTimeYallaOrder;//وقت الرحلة
//   DateTime CreatedOrder;//وقت انشاء الرحلة
//   int StatusOrder;
//   //0- الغاء الرحلة كلياً ١- ارسال الطلب وانتظار الاستجابة
//   // ٢- عدم الموافقه من قبل سائق التكسي
//   // ٣-استجابة
//   // ٤- وصول السائق
//   //٥- انطلاق وبدايه
//   // ٦-توقف اثناء الرحلة
//   // ٧- وصول
//   // ٨ - دفع
//   // دفع نجح ٩
//
//
// // Driver Suggestion السائق المقترح
//
//   String uidDriverSuggestion;
//   int taxiIndexSuggestion;
//   String CarNumberSuggestion;
//   String CarModelSuggestion;
//   String CarTypeSuggestion;
//   String CarColorSuggestion;
//
//   String TaxiTypeSuggestion;
//   int    TaxiTypeIDSuggestion;
//
//   double    rateDriverPublicSuggestion;
//   String NameDriverSuggestion;
//   String UrlImageDriverSuggestion;
//   String MobileDriverSuggestion;
//
//   //Driver info السائق المستجيب
//   String uidDriverResponse;
//   int taxiIndexResponse;
//   String CarNumberResponse;
//   String CarModelResponse;
//   String CarTypeResponse;
//   String CarColorResponse;
//
//   String TaxiTypeResponse;
//
//   int    rateDriverPublicResponse;
//   String NameDriverResponse;
//   String UrlImageDriverResponse;
//   String MobileDriverResponse;
//
//   int CancelStatus;  //سبب الالغاء
//   //0 لا يوجد الغاء
//   //1 يوجد الغاء
//   String UIDcancel;  // id من قام باالالغاء
//   String HowCancel;  //Captin or Careem
//   DateTime timeCancel;//وقت الالغاء
//   double durationCancel;//الوقت ماخوذ للالغاء
//   String causeCancel;// سبب الالغاء
//   double taxCancel;//ضريبة الالغاء
//
//   DateTime ResponceTime;
//   GeoPoint locationResponseLatLong;
//
//   DateTime ArrivalTimeToUser;
//
//   //الموقع بدء الرحلة السائق
//   String AddressStartRespnce;
//   GeoPoint LatLongStartRespnce;
//
//
//   //وقت بدء الرحلة
//   DateTime timeBeginTrip;
//   double durationWaitUserToBeginTrip;
//
//   //وقت انتهاء الرحلة
//   DateTime timeEndTrip;
//   double TimeAllTrip;
//   double distanceAllTrip;
//   //الموقع انتهاء الرحلة السائق
//   String AddressEndRespnce;
//   GeoPoint LatLongEndRespnce;
//
//
//
//
//   //timeStopDuration
//   int durationStopInTrip;
// //  List<Map<String,String>> listStoped;
//
//
//
//
//
//   double InWalt;
//   int useWalt;
//   double InGift;
//   int useGift;
//   int freeTrip;//رحلة مجانية
//   double Clarifying;//الكلفة النهائية
//   int PayMethod;//طريقة الدفع
//   double AmountGetting;//المبلغ المدفوع
//   double RemainingAmount;//المبلغ الباقي
//
//
//   //int freeTrip;//رحلة مجانية
//   String Currency;
//   int isPay;
//   String issueDisc;
//   DateTime timePay;//تاريخ التسوية
//   DateTime transid_date;
//   double ProgramRatio;//نسبة البرنامج
//   double OfficeShare;//قيمة النسبة التي تعطى للمكتب
//   double EPGPercentage;
//   double EPGShare;
//
//   double CaptinShare;//حصة الكابتن من الرحلة
//   int SettlementWasMade;//تم التسوية مع الكابتن
//   //0 initall value
//   //1 تم اجراء المقاصة
//   // الزبون دفع للمكتب لكن المكتب يم يدفع حصة الكابتن بعد 2
//   // 3 الزبون دفع للكابتن لكن لم تصل حصة المكتب بعد
//   DateTime SettlementWasMadeDate;//تاريخ التسوية
//
//  String billerid;
//   String RRN;
//   String CardNo;
//   //رقم العملية الراجعة من شركة الدفع
// //  int SettlementWithEpgWasMade;//تم التسوية مع شركة الدفع
// //  DateTime SettlementWithEpgWasMadeDate;//تاريخ التسوية
//
//
//   int feedbackStatus;
//   int rateDriverFeedback;
//   String feedbackNoti;
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//   Map<String, dynamic> toJson() => _itemToJson(this);
//   Map<String, dynamic> _itemToJson(YallaOrder instance) {
//     return <String, dynamic>{
//       'BirthDayUser': instance.BirthDayUser??'',
//       'uidUser' : instance.uidUser??'',
//       'NameUser' : instance.NameUser??'',
//       'BirthDayUser': instance.BirthDayUser??'',
//       'EmailUser': instance.EmailUser??'',
//       'GenderUser': instance.GenderUser??'',
//       'MobileUser': instance.MobileUser??'',
//
//       'ForHowName': instance.ForHowName??'',
//       'ForHowMob': instance.ForHowMob??'',
//
//
//       //Request
// //الموقع الاول
//     'AddressStartRequest' : instance.AddressStartRequest??'',
//     'LatLongStartRequest' : instance.LatLongStartRequest,
//
// //الموقع الثاني
//     'AddressEndRequest' : instance.AddressEndRequest??'',
//     'LatLongEndRequest' : instance.LatLongEndRequest,
//
// //النطاق والمسافة المقدرة والمدةالمقدرة والكلفة المقدرة
//     'OfficeID' : instance.OfficeID??'',
//     'OfficeName' : instance.OfficeName??'',
//     'regionName' : instance.regionName??'',
//     'regionID' : instance.regionID??'',
//     'distanceRequest' : instance.distanceRequest??0,
//     'durationRequest' : instance.durationRequest??0,
//     'costRequest' : instance.costRequest??0,
//
//     'BookingNow': instance.BookingNow??1,
//     'TypeTripForHow' : instance.TypeTripForHow??1,
//     'TypeTrip' : instance.TypeTrip??1,
//     'dateTimeYallaOrder' : instance.dateTimeYallaOrder??DateTime.now(),
//     'CreatedOrder': instance.CreatedOrder??DateTime.now(),
//     //'StatusOrder' : instance.StatusOrder==9?10:instance.StatusOrder,
//       'StatusOrder' : instance.StatusOrder,
//       //0- الغاء الرحلة كلياً ١- ارسال الطلب وانتظار الاستجابة
//       // ٢- عدم الموافقه من قبل سائق التكسي
//       // ٣-استجابة
//       // ٤- وصول السائق
//       //٥- انطلاق وبدايه
//       // ٦-توقف اثناء الرحلة
//       // ٧- وصول
//       // ٨ - دفع
//
//     //Suggestion
//     //Response
//
//     //Driver info Suggestion
//     'uidDriverSuggestion': instance.uidDriverSuggestion??'',
//     'taxiIndexSuggestion': instance.taxiIndexSuggestion??0,
//
//
//     'CarNumberSuggestion' : instance.CarNumberSuggestion??'',
//     'CarModelSuggestion': instance.CarModelSuggestion??'',
//     'CarTypeSuggestion' : instance.CarTypeSuggestion??'',
//     'CarColorSuggestion': instance.CarColorSuggestion??'',
//     'TaxiTypeSuggestion': instance.TaxiTypeSuggestion??'',
//     'TaxiTypeIDSuggestion': instance.TaxiTypeIDSuggestion??0,
//
//
//     'rateDriverPublicSuggestion' : instance.rateDriverPublicSuggestion??0,
//     'NameDriverSuggestion' : instance.NameDriverSuggestion??'',
//     'UrlImageDriverSuggestion': instance.UrlImageDriverSuggestion??'',
//      'MobileDriverSuggestion' : instance.MobileDriverSuggestion??'',
//
//     //Driver info Response
//     'uidDriverResponse' : instance.uidDriverResponse??'',
//     'taxiIndexResponse' : instance.taxiIndexResponse??0,
//
//     'CarNumberResponse' : instance.CarNumberResponse??'',
//     'CarModelResponse' : instance.CarModelResponse??'',
//     'CarTypeResponse'  : instance.CarTypeResponse??'',
//     'CarColorResponse' : instance.CarColorResponse??'',
//     'TaxiTypeResponse' : instance.TaxiTypeResponse??'',
//     'rateDriverPublicResponse' : instance.rateDriverPublicResponse??0,
//     'NameDriverResponse' : instance.NameDriverResponse??'',
//       'UrlImageDriverResponse' : instance.UrlImageDriverResponse??'',
//       'MobileDriverResponse' : instance.MobileDriverResponse??'',
//
//
//       'CancelStatus' : instance.CancelStatus??0,
//       'UIDcancel' : instance.UIDcancel??'',
//       'HowCancel': instance.HowCancel??'', //من الغا
//     'timeCancel': instance.timeCancel??DateTime.now(), //وقت الالغاء
//     'durationCancel': instance.durationCancel??0, //الوقت ماخوذ للالغاء
//     'causeCancel': instance.causeCancel??'',// سبب الالغاء
//     'taxCancel': instance.taxCancel??0, //ضريبة الالغاء
//
//     'ResponceTime': instance.ResponceTime??DateTime.now(),
//     'locationResponseLatLong': instance.locationResponseLatLong,
//
//     'ArrivalTimeToUser': instance.ArrivalTimeToUser??DateTime.now(),
//
//     //الموقع الاول السائق
//     'AddressStartRespnce': instance.AddressStartRespnce??'',
//     'LatLongStartRespnce': instance.LatLongStartRespnce??GeoPoint(0,0),
//
//
//     //وقت بدء الرحلة
//     'timeBeginTrip' : instance.timeBeginTrip??DateTime.now(),
//     'durationWaitUserToBeginTrip': instance.durationWaitUserToBeginTrip??0,
//
//     //وقت انتهاء الرحلة
//     'timeEndTrip': instance.timeEndTrip??DateTime.now(),
//     'TimeAllTrip': instance.TimeAllTrip??DateTime.now(),
//      'distanceAllTrip':instance.distanceAllTrip??0,
//     //الموقع الوصول السائق
//     'AddressEndRespnce': instance.AddressEndRespnce??'',
//     'LatLongEndRespnce': instance.LatLongEndRespnce??GeoPoint(0,0),
//
//     //timeStopDuration
//     'durationStopInTrip': instance.durationStopInTrip??0,
// //    'listStoped': instance.listStoped,
//
//     'Clarifying': instance.Clarifying??0, //الكلفة النهائية
//     'InWalt': instance.InWalt??0,
//     'useWalt': instance.useWalt??0,
//     'InGift': instance.InGift??0,
//     'useGift' : instance.useGift??0,
//     'freeTrip' : instance.freeTrip??0,
//
//
//
//     'PayMethod': instance.PayMethod??0,
//     'AmountGetting' : instance.AmountGetting??0,
//     'RemainingAmount' : instance.RemainingAmount??0,
//
//
//
//     'Currency': instance.Currency,
//     'isPay': instance.isPay??0,
//     'issueDisc': instance.issueDisc,
//     'timePay': instance.timePay??DateTime.now(),
//      'transid_date': instance.transid_date??DateTime.now(),
//
//     'ProgramRatio': instance.ProgramRatio??0,
//     'OfficeShare': instance.OfficeShare??0,
//     'EPGPercentage': instance.EPGPercentage??0,
//     'EPGShare': instance.EPGShare??0,
//     'CaptinShare': instance.CaptinShare??0,
//     'SettlementWasMade': instance.SettlementWasMade??0,
//     'SettlementWasMadeDate': instance.SettlementWasMadeDate??DateTime.now(),
//
//     'billerid':instance.billerid??'',
//     'RRN':instance.RRN??'',
//       'CardNo':instance.CardNo??'',
//     'feedbackStatus' : instance.feedbackStatus??0,
//     'rateDriverFeedback': instance.rateDriverFeedback??0,
//     'feedbackNoti' : instance.feedbackNoti??''
//     };
//   }
//
//   YallaOrder.fromMap(Map<String, dynamic> mapData) {
//     this.uidUser= mapData['uidUser']??'';
//     this.NameUser= mapData['NameUser']??'';
//     this.BirthDayUser= mapData['BirthDayUser']??'';
//     this.EmailUser= mapData['EmailUser']??'';
//     this.GenderUser= mapData['GenderUser']??'';
//     this.MobileUser= mapData['MobileUser']??'';
//
//     this.ForHowName= mapData['ForHowName']??'';
//     this.ForHowMob= mapData['ForHowMob']??'';
//
//
//
//     //Request
// //الموقع الاول
//     this.AddressStartRequest= mapData['AddressStartRequest']??'';
//     this.LatLongStartRequest= mapData['LatLongStartRequest']??GeoPoint(0.0,0.0);
//
// //الموقع الثاني
//     this.AddressEndRequest= mapData['AddressEndRequest']??'';
//     this.LatLongEndRequest= mapData['LatLongEndRequest']??GeoPoint(0.0,0.0);
//
// //النطاق والمسافة المقدرة والمدةالمقدرة والكلفة المقدرة
//     this.OfficeID= mapData['OfficeID']??'';
//     this.OfficeName= mapData['OfficeName']??'';
//     this.regionName= mapData['regionName']??'';
//     this.regionID= mapData['regionID']??'';
//     this.distanceRequest=double.tryParse(mapData['distanceRequest'].toString()??'0') ;
//     this.durationRequest= double.tryParse(mapData['durationRequest'].toString()??'0');
//     this.costRequest= double.tryParse(mapData['costRequest'].toString()??'0');
//
//
//     this.BookingNow =int.tryParse(mapData['BookingNow'].toString()??'1');
//     this.TypeTripForHow =int.tryParse(mapData['TypeTripForHow'].toString()??'1');
//     this.TypeTrip =int.tryParse(mapData['TypeTrip'].toString()??'1');
//     //this.dateTimeYallaOrder = mapData['dateTimeYallaOrder'] == null ? null : DateTime.fromMillisecondsSinceEpoch(mapData['dateTimeYallaOrder'].millisecondsSinceEpoch);
// //    this.dateTimeYallaOrder = mapData['dateTimeYallaOrder'] == null ? null :  mapData['dateTimeYallaOrder'];
//     this.dateTimeYallaOrder = mapData['dateTimeYallaOrder'] == null ? null :DateTime.fromMillisecondsSinceEpoch(mapData['dateTimeYallaOrder'].millisecondsSinceEpoch);
//    this.CreatedOrder   = mapData['CreatedOrder'] == null ? null :DateTime.fromMillisecondsSinceEpoch(mapData['CreatedOrder'].millisecondsSinceEpoch);
//     this.StatusOrder= int.tryParse(mapData['StatusOrder'].toString()??'0');
//     //0- الغاء الرحلة كلياً ١- ارسال الطلب وانتظار الاستجابة
//     // ٢- عدم الموافقه من قبل سائق التكسي
//     // ٣-استجابة
//     // ٤- وصول السائق
//     //٥- انطلاق وبدايه
//     // ٦-توقف اثناء الرحلة
//     // ٧- وصول
//     // ٨ - دفع
//
//
//     //Driver info Suggestion
//     this.uidDriverSuggestion =  mapData['uidDriverSuggestion']??'';
//     this.taxiIndexSuggestion =  mapData['taxiIndexSuggestion']??0;
//
//
//     this.CarNumberSuggestion =  mapData['CarNumberSuggestion']??'';
//     this.CarModelSuggestion =  mapData['CarModelSuggestion']??'';
//     this.CarTypeSuggestion =  mapData['CarTypeSuggestion']??'';
//     this.CarColorSuggestion =  mapData['CarColorSuggestion']??'';
//
//     this.TaxiTypeSuggestion =  mapData['TaxiTypeSuggestion']??'';
//
//     this.TaxiTypeIDSuggestion = int.tryParse(  mapData['TaxiTypeIDSuggestion']??'0');
//
//
//
//     this.rateDriverPublicSuggestion =  double.tryParse( mapData['rateDriverPublicSuggestion'].toString()??'0');
//     this.NameDriverSuggestion =  mapData['NameDriverSuggestion']??'';
//     this.UrlImageDriverSuggestion =  mapData['UrlImageDriverSuggestion']??'';
//     this.MobileDriverSuggestion =  mapData['MobileDriverSuggestion']??'';
//
//     //Driver info  Response
//     this.uidDriverResponse= mapData['uidDriverResponse']??'';
//     this.taxiIndexResponse= mapData['taxiIndexResponse']??0;
//
//     this.CarNumberResponse = mapData['CarNumberResponse']??'';
//     this.CarModelResponse =   mapData['CarModelResponse']??'';
//     this.CarTypeResponse= mapData['CarTypeResponse']??'';
//     this.CarColorResponse= mapData['CarColorResponse']??'';
//     this.TaxiTypeResponse= mapData['TaxiTypeResponse']??'';
//     this.rateDriverPublicResponse= int.tryParse( mapData['rateDriverPublicResponse'].toString()??'0');
//     this.NameDriverResponse= mapData['NameDriverResponse']??'';
//     this.UrlImageDriverResponse= mapData['UrlImageDriverResponse']??'';
//     this.MobileDriverResponse= mapData['MobileDriverResponse']??'';
//
//
//
//     this.CancelStatus=  int.tryParse(mapData['CancelStatus'].toString()??'0');
//     this.UIDcancel= mapData['UIDcancel']??'';
//     this.HowCancel= mapData['HowCancel']??'';//من الغا
//     this.timeCancel=  mapData['timeCancel'] == null ? null : DateTime.fromMillisecondsSinceEpoch(mapData['timeCancel'].millisecondsSinceEpoch);
// ///////////////////////////////////////////////    this.timeCancel=DateTime.tryParse(mapData['timeCancel'].millisecondsSinceEpoch);// .millisecondsSinceEpoch);//وقت الالغاء // DateFormat("dd/MM/yyyy HH:mm:ss").parse(mapData['timeCancel'].millisecondsSinceEpoch)??DateTime.now();//
//     this.durationCancel=  double.tryParse(mapData['durationCancel'].toString()??'0');//الوقت ماخوذ للالغاء
//     this.causeCancel= mapData['causeCancel']??'';// سبب الالغاء
//     this.taxCancel= double.tryParse(mapData['taxCancel'].toString()??'0');//ضريبة الالغاء
//     this.ResponceTime= mapData['ResponceTime'] == null ? null : DateTime.fromMillisecondsSinceEpoch(mapData['ResponceTime'].millisecondsSinceEpoch);
// //        mapData['ResponceTime'].millisecondsSinceEpoch);
//
//     this.locationResponseLatLong= mapData['locationResponseLatLong']??GeoPoint(0.0,0.0);
//     this.ArrivalTimeToUser= mapData['ArrivalTimeToUser'] == null ? null : DateTime.fromMillisecondsSinceEpoch(mapData['ArrivalTimeToUser'].millisecondsSinceEpoch);
// //////////////////    mapData['ArrivalTimeToUser'].millisecondsSinceEpoch)??'';
//     //الموقع الاول السائق
//     this.AddressStartRespnce= mapData['AddressStartRespnce']??'';
//     this.LatLongStartRespnce= mapData['LatLongStartRespnce']??GeoPoint(0.0,0.0);
//     //وقت بدء الرحلة
//     this.timeBeginTrip= mapData['timeBeginTrip'] == null ? null : DateTime.fromMillisecondsSinceEpoch(mapData['timeBeginTrip'].millisecondsSinceEpoch);// mapData['timeBeginTrip'].millisecondsSinceEpoch);
//     this.durationWaitUserToBeginTrip= double.tryParse(mapData['durationWaitUserToBeginTrip'].toString()??'0');
//     //وقت انتهاء الرحلة
//     this.timeEndTrip= mapData['timeEndTrip'] == null ? null : DateTime.fromMillisecondsSinceEpoch(mapData['timeEndTrip'].millisecondsSinceEpoch);//  mapData['timeEndTrip'].millisecondsSinceEpoch);
//     this.TimeAllTrip= double.tryParse(mapData['TimeAllTrip'].toString()??'0');
//     this.distanceAllTrip= double.tryParse(mapData['distanceAllTrip'].toString()??'0');
//
//     //الموقع الوصول السائق
//     this.AddressEndRespnce= mapData['AddressEndRespnce']??'';
//     this.LatLongEndRespnce= mapData['LatLongEndRespnce']??GeoPoint(0.0,0.0);
//
//     //timeStopDuration
//     this.durationStopInTrip=int.tryParse( mapData['durationStopInTrip']??'0');
// //    this.listStoped= mapData['listStoped']??List<Map<String,String>>;
//
//     this.Clarifying= double.tryParse(mapData['Clarifying'].toString()??'0');//الكلفة النهائية
//     this.InWalt= double.tryParse(mapData['InWalt'].toString()??'0');
//     this.useWalt= int.tryParse(mapData['useWalt'].toString()??'0');
//     this.InGift= double.tryParse(mapData['InGift'].toString()??'0');
//     this.useGift= int.tryParse(mapData['useGift'].toString()??'0');
//     this.freeTrip= int.tryParse(mapData['freeTrip'].toString()??'0');
//
// //
// //
//     this.PayMethod= int.tryParse(mapData['PayMethod'].toString()??'0');
//     this.AmountGetting= double.tryParse(mapData['AmountGetting'].toString()??'0');
//     this.RemainingAmount= double.tryParse(mapData['RemainingAmount'].toString()??'0');
//
//
//     this.Currency =   mapData['Currency'].toString() ;
//     this.isPay =   mapData['isPay']??0;
//     this.issueDisc =   mapData['issueDisc'].toString();
//     this.timePay =  mapData['timePay'] == null ? null : DateTime.fromMillisecondsSinceEpoch(mapData['timePay'].millisecondsSinceEpoch);//  mapData['timePay'].millisecondsSinceEpoch);
//     this.transid_date =  mapData['transid_date'] == null ? null : DateTime.fromMillisecondsSinceEpoch(mapData['transid_date'].millisecondsSinceEpoch);//  mapData['transid_date'].millisecondsSinceEpoch);
//
//     this.ProgramRatio =  double.tryParse(mapData['ProgramRatio'].toString()??'0');
//     this.OfficeShare =  double.tryParse(mapData['OfficeShare'].toString()??'0');
//     this.EPGPercentage =  double.tryParse(mapData['EPGPercentage'].toString()??'0');
//     this.EPGShare =  double.tryParse(mapData['EPGShare'].toString()??'0');
//     this.CaptinShare =  double.tryParse(mapData['CaptinShare'].toString()??'0');
//     this.SettlementWasMade =   mapData['SettlementWasMade']??0;
//     this.SettlementWasMadeDate =  mapData['SettlementWasMadeDate'] == null ? null : DateTime.fromMillisecondsSinceEpoch(mapData['SettlementWasMadeDate'].millisecondsSinceEpoch);//  mapData['timeEndTrip'].millisecondsSinceEpoch);
//
//
//     this.billerid   =   mapData['billerid'].toString()??'' ;
//     this.RRN   =   mapData['RRN'].toString()??'' ;
//     this.CardNo   =   mapData['CardNo'].toString()??'' ;
//     this.feedbackStatus= int.tryParse(mapData['feedbackStatus'].toString()??'0');
//     this.rateDriverFeedback= int.tryParse(mapData['rateDriverFeedback'].toString()??'0');
//     this.feedbackNoti= mapData['feedbackNoti']??'';
//   }
//   YallaOrder.fromMapID(String did,Map<String, dynamic> mapData) {
//     this.documentID = did;
//
//     this.uidUser= mapData['uidUser']??'';
//     this.NameUser= mapData['NameUser']??'';
//     this.BirthDayUser= mapData['BirthDayUser']??'';
//     this.EmailUser= mapData['EmailUser']??'';
//     this.GenderUser= mapData['GenderUser']??'';
//     this.MobileUser= mapData['MobileUser']??'';
//
//     this.ForHowName= mapData['ForHowName']??'';
//     this.ForHowMob= mapData['ForHowMob']??'';
//
//     //Request
// //الموقع الاول
//     this.AddressStartRequest= mapData['AddressStartRequest']??'';
//     this.LatLongStartRequest= mapData['LatLongStartRequest']??GeoPoint(0.0,0.0);
//
// //الموقع الثاني
//     this.AddressEndRequest= mapData['AddressEndRequest']??'';
//     this.LatLongEndRequest= mapData['LatLongEndRequest']??GeoPoint(0.0,0.0);
//
//     this.OfficeID= mapData['OfficeID']??'';
//     this.OfficeName= mapData['OfficeName']??'';
//     this.regionName= mapData['regionName']??'';
//     this.regionID= mapData['regionID']??'';
//     this.distanceRequest=double.tryParse(mapData['distanceRequest'].toString()??'0') ;
//     this.durationRequest= double.tryParse(mapData['durationRequest'].toString()??'0');
//     this.costRequest= double.tryParse(mapData['costRequest'].toString()??'0');
//
//     this.BookingNow =int.tryParse(mapData['BookingNow'].toString()??'1');
//     this.TypeTripForHow =int.tryParse(mapData['TypeTripForHow'].toString()??'1');
//     this.TypeTrip =int.tryParse(mapData['TypeTrip'].toString()??'1');
//     this.dateTimeYallaOrder = mapData['dateTimeYallaOrder'] == null ? null :DateTime.fromMillisecondsSinceEpoch(mapData['dateTimeYallaOrder'].millisecondsSinceEpoch);
//     this.CreatedOrder   = mapData['CreatedOrder'] == null ? null :DateTime.fromMillisecondsSinceEpoch(mapData['CreatedOrder'].millisecondsSinceEpoch);
//     this.StatusOrder= int.tryParse(mapData['StatusOrder'].toString()??'0');
//     //0- الغاء الرحلة كلياً ١- ارسال الطلب وانتظار الاستجابة
//     // ٢- عدم الموافقه من قبل سائق التكسي
//     // ٣-استجابة
//     // ٤- وصول السائق
//     //٥- انطلاق وبدايه
//     // ٦-توقف اثناء الرحلة
//     // ٧- وصول
//     // ٨ - دفع
//
//
//     //Driver info Suggestion
//     this.uidDriverSuggestion =  mapData['uidDriverSuggestion']??'';
//     this.taxiIndexSuggestion =  mapData['taxiIndexSuggestion']??0;
//
//
//     this.CarNumberSuggestion =  mapData['CarNumberSuggestion']??'';
//     this.CarModelSuggestion =  mapData['CarModelSuggestion']??'';
//     this.CarTypeSuggestion =  mapData['CarTypeSuggestion']??'';
//     this.CarColorSuggestion =  mapData['CarColorSuggestion']??'';
//
//     this.TaxiTypeSuggestion =  mapData['TaxiTypeSuggestion']??'';
//     this.TaxiTypeIDSuggestion = int.tryParse(  mapData['TaxiTypeIDSuggestion'].toString()??'0');
//     this.rateDriverPublicSuggestion =  double.tryParse( mapData['rateDriverPublicSuggestion'].toString()??'0');
//     this.NameDriverSuggestion =  mapData['NameDriverSuggestion']??'';
//     this.UrlImageDriverSuggestion =  mapData['UrlImageDriverSuggestion']??'';
//     this.MobileDriverSuggestion =  mapData['MobileDriverSuggestion']??'';
//
//
//     //Driver info  Response
//     this.uidDriverResponse= mapData['uidDriverResponse']??'';
//     this.taxiIndexResponse= mapData['taxiIndexResponse']??0;
//
//     this.CarNumberResponse = mapData['CarNumberResponse']??'';
//     this.CarModelResponse =  mapData['CarModelResponse']??'';
//     this.CarTypeResponse= mapData['CarTypeResponse']??'';
//     this.CarColorResponse= mapData['CarColorResponse']??'';
//     this.TaxiTypeResponse= mapData['TaxiTypeResponse']??'';
//     this.rateDriverPublicResponse= int.tryParse( mapData['rateDriverPublicResponse'].toString()??'0');
//     this.NameDriverResponse= mapData['NameDriverResponse']??'';
//     this.UrlImageDriverResponse= mapData['UrlImageDriverResponse']??'';
//     this.MobileDriverResponse= mapData['MobileDriverResponse']??'';
//
//     this.CancelStatus=  int.tryParse(mapData['CancelStatus'].toString()??'0');
//     this.UIDcancel= mapData['UIDcancel']??'';
//     this.HowCancel= mapData['HowCancel']??'';//من الغا
//     this.timeCancel=  mapData['timeCancel'] == null ? null :DateTime.fromMillisecondsSinceEpoch(mapData['timeCancel'].millisecondsSinceEpoch);
// ///////////////////////////////////////////////    this.timeCancel=DateTime.tryParse(mapData['timeCancel'].millisecondsSinceEpoch);// .millisecondsSinceEpoch);//وقت الالغاء // DateFormat("dd/MM/yyyy HH:mm:ss").parse(mapData['timeCancel'].millisecondsSinceEpoch)??DateTime.now();//
//     this.durationCancel=  double.tryParse(mapData['durationCancel'].toString()??'0');//الوقت ماخوذ للالغاء
//     this.causeCancel= mapData['causeCancel']??'';// سبب الالغاء
//     this.taxCancel= double.tryParse(mapData['taxCancel'].toString()??'0');//ضريبة الالغاء
//     this.ResponceTime= mapData['ResponceTime'] == null ? null : DateTime.fromMillisecondsSinceEpoch(mapData['ResponceTime'].millisecondsSinceEpoch);
// //        mapData['ResponceTime'].millisecondsSinceEpoch);
//
//     this.locationResponseLatLong= mapData['locationResponseLatLong']??GeoPoint(0.0,0.0);
//     this.ArrivalTimeToUser= mapData['ArrivalTimeToUser'] == null ? null : DateTime.fromMillisecondsSinceEpoch(mapData['ArrivalTimeToUser'].millisecondsSinceEpoch);
// //////////////////    mapData['ArrivalTimeToUser'].millisecondsSinceEpoch)??'';
//     //الموقع الاول السائق
//     this.AddressStartRespnce= mapData['AddressStartRespnce']??'';
//     this.LatLongStartRespnce= mapData['LatLongStartRespnce']??GeoPoint(0.0,0.0);
//     //وقت بدء الرحلة
//     this.timeBeginTrip= mapData['timeBeginTrip'] == null ? null : DateTime.fromMillisecondsSinceEpoch(mapData['timeBeginTrip'].millisecondsSinceEpoch);// mapData['timeBeginTrip'].millisecondsSinceEpoch);
//     this.durationWaitUserToBeginTrip= double.tryParse(mapData['durationWaitUserToBeginTrip'].toString()??'0');
//     //وقت انتهاء الرحلة
//     this.timeEndTrip= mapData['timeEndTrip'] == null ? null : DateTime.fromMillisecondsSinceEpoch(mapData['timeEndTrip'].millisecondsSinceEpoch);//  mapData['timeEndTrip'].millisecondsSinceEpoch);
//     this.TimeAllTrip= double.tryParse(mapData['TimeAllTrip'].toString()??'0');
//     this.distanceAllTrip= double.tryParse(mapData['distanceAllTrip'].toString()??'0.0');
//     //الموقع الوصول السائق
//     this.AddressEndRespnce= mapData['AddressEndRespnce']??'';
//     this.LatLongEndRespnce= mapData['LatLongEndRespnce']??GeoPoint(0.0,0.0);
//
//     //timeStopDuration
//     this.durationStopInTrip=int.tryParse( mapData['durationStopInTrip'].toString()??'0');
// //    this.listStoped= mapData['listStoped']??List<Map<String,String>>;
//
//     this.Clarifying= double.tryParse(mapData['Clarifying'].toString()??'0');//الكلفة النهائية
//     this.InWalt= double.tryParse(mapData['InWalt'].toString()??'0');
//     this.useWalt= int.tryParse(mapData['useWalt'].toString()??'0');
//     this.InGift= double.tryParse(mapData['InGift'].toString()??'0');
//     this.useGift= int.tryParse(mapData['useGift'].toString()??'0');
//     this.freeTrip= int.tryParse(mapData['freeTrip'].toString()??'0');
// //
// //
//     this.PayMethod= int.tryParse(mapData['PayMethod'].toString()??'0');
//     this.AmountGetting= double.tryParse(mapData['AmountGetting'].toString()??'0');
//     this.RemainingAmount= double.tryParse(mapData['RemainingAmount'].toString()??'0');
//
//     this.PayMethod= int.tryParse(mapData['PayMethod'].toString()??'0');
//     this.AmountGetting= double.tryParse(mapData['AmountGetting'].toString()??'0');
//     this.RemainingAmount= double.tryParse(mapData['RemainingAmount'].toString()??'0');
//
//
//     this.Currency =   mapData['Currency'].toString() ;
//     this.isPay =   mapData['isPay']??0;
//     this.issueDisc =   mapData['issueDisc'].toString();
//     this.timePay =  mapData['timePay'] == null ? null : DateTime.fromMillisecondsSinceEpoch(mapData['timePay'].millisecondsSinceEpoch);//  mapData['timeEndTrip'].millisecondsSinceEpoch);
//     this.transid_date =  mapData['transid_date'] == null ? null : DateTime.fromMillisecondsSinceEpoch(mapData['transid_date'].millisecondsSinceEpoch);//  mapData['transid_date'].millisecondsSinceEpoch);
//
//     this.ProgramRatio =  double.tryParse(mapData['ProgramRatio'].toString()??'0');
//     this.OfficeShare =  double.tryParse(mapData['OfficeShare'].toString()??'0');
//     this.EPGPercentage =  double.tryParse(mapData['EPGPercentage'].toString()??'0');
//     this.EPGShare =  double.tryParse(mapData['EPGShare'].toString()??'0');
//     this.CaptinShare =  double.tryParse(mapData['CaptinShare'].toString()??'0');
//     this.SettlementWasMade =   mapData['SettlementWasMade']??0;
//     this.SettlementWasMadeDate =  mapData['SettlementWasMadeDate'] == null ? null : DateTime.fromMillisecondsSinceEpoch(mapData['SettlementWasMadeDate'].millisecondsSinceEpoch);//  mapData['timeEndTrip'].millisecondsSinceEpoch);
//     this.billerid   =   mapData['billerid'].toString()??'' ;
//     this.RRN   =   mapData['RRN'].toString()??'' ;
//     this.CardNo   =   mapData['CardNo'].toString()??'' ;
//
//     this.feedbackStatus= int.tryParse(mapData['feedbackStatus'].toString()??'0');
//     this.rateDriverFeedback= int.tryParse(mapData['rateDriverFeedback'].toString()??'0');
//     this.feedbackNoti= mapData['feedbackNoti']??'';
//   }
//
// }
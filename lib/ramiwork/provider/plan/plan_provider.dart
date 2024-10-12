import 'package:flutter/cupertino.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';


class PlanProvider extends ChangeNotifier{


  List plansList=[
    {
      "title":"باقة الريلز",
      "body":"هذه الباقة تسمح لك بظهور اعلاناتك مع مقاطع الريلز اعلى شاشة التطبيق مما يزيد فرص بيع منتجاتك او خدماتك",
      "icon":ImageLinksConstant.shopremoveIcon,
      "plans":"",
      "isSelected":false,
      "selectedIndex":-1,
    },
    {
      "title":"باقة اسال جحا",
      "body":"من خلال هذه الباقة يمكنك توجيه اسئلتك للمختصين للإجابة عليها",
      "icon":ImageLinksConstant.quijuhaPlanIcon,
      "plans":"",
      "isSelected":false,
      "selectedIndex":-1,
    },

    {
      "title":"باقة الإعلانات الرئيسية",
      "body":"هذه الباقة تسمح لك بأظهار اعلاناتك و خدماتك ضمن الإعلانات المعروضة على الشاشة الرئيسية للتطبيق",
      "icon":ImageLinksConstant.microplanIcon,
      "plans":"",
      "isSelected":false,
      "selectedIndex":-1,
    },
    {
      "title":" باقة العروض مميزة",
      "body":"من خلال هذه الباقة يمكنك تمييز اعلاناتك عن باقي الإعلانات من خلال الظهر ضمن القائمة الرئيسية ضمن الإعلانات المميزة",
      "icon":ImageLinksConstant.percplanIcon,
      "plans":"",
      "isSelected":false,
      "selectedIndex":-1,
    },
    {
      "title":"باقة عروض تمييز المتجر",
      "body":"هذه الباقة من خلالها يمكنك تمييز متجرك عن باقي المتاجر لجذب عدد زوار اكثر",
      "icon":ImageLinksConstant.storePlanIcon,
      "plans":"",
      "isSelected":false,
      "selectedIndex":-1,
    },
  ];


  int canSendData=0;
  selectedIndex(currentSelectedIndex,index,planSelected){
    plansList[currentSelectedIndex]["selectedIndex"]=index;
    plansList[currentSelectedIndex]["isSelected"]=true;
    plansList[currentSelectedIndex]["plans"]=planSelected;
    checkCanSendData();
    notifyListeners();
  }

  checkCanSendData(){
    canSendData=0;
    for (var element in plansList) {
      print(element["isSelected"]);

      if(element["isSelected"]==true){

        canSendData++;
        notifyListeners();
      }
    }
  }
  unSelectedIndex(currentSelectedIndex){
    plansList[currentSelectedIndex]["selectedIndex"]=-1;
    plansList[currentSelectedIndex]["isSelected"]=false;
    plansList[currentSelectedIndex]["plans"]="";
    checkCanSendData();
    notifyListeners();
  }
}

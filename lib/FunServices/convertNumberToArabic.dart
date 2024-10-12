// void main() {
class FunFun {
  static String convertNumberToArabic(String mainNumberStr) {

    if (int.tryParse(mainNumberStr) == null) {
      return 'Only Number are allowed';
    }
    int number=0;
    number = int.parse(mainNumberStr);
    if (number == 0) {
      return "صفر";
    }


    if(number > 100000000000000) {
      return "فوق المتوقع";
    }
    final basic = ["", "واحد", "اثنان", "ثلاث", "أربع", "خمس", "ست", "سبع", "ثمان", "تسع"];

    final units = [
      ""
      , "واحد"
      , "اثنان"
      , "ة"
    ];
    final sptens = [
      ""
      , "احد عشر"
      , "اثنى عشر"
      , "ة عشر" ];
    final tens = [
      ""
      ,"عشرة"
      ,"عشرون"
      , "ون"];
    final hundreds = [
      ""
      , "مائة"
      , "مئتان"
      , "مائة"];
    final thusnds = [
      ""
      , "الف"
      , "ألفان"
      , "الاف"
    ];
    final millions = [
      ""
      , "مليون"
      , "مليونان"
      , "ملايين"];
    final billions = [
      ""
      , "مليار"
      , "مليارين"
      , "مليارات"];
    final terlion = [
      ""
      , "ترليون"
      , "ترليونين"
      , "ترليونات"];

    final levelConvert=[[],thusnds,millions,billions,terlion];


    String result = "";
    String strNumber = number.toString();
    int lingthNum = strNumber.length;
    //print(lingthNum);
    if(lingthNum<15){
      int dif = 15 - lingthNum;
      String tmp="";
      for(int i=0;i<dif;++i){
        tmp+="0";
      }
      strNumber=tmp+strNumber;
    }
    int remaining = number;
    //print(strNumber);

    for(int ipr=0;ipr<5;ipr++){
      String strnumsub=strNumber.substring(ipr*3,(ipr+1)*3);
      //print(strnumsub);
//     //print(strnumsub[strnumsub.length-1]);
      int intSubSet = int.parse(strnumsub);
      String subStrPro="";

      if(intSubSet>0 &&intSubSet<3 ){
        subStrPro += (ipr < 4? (' ' + (levelConvert[5-(ipr+1)])[intSubSet]):'');
      } else if(intSubSet>2){

        String top = strnumsub.substring(0,1);
        // print(top);
        int topint=int.parse(top);

//       topint>0?subStrPro>2?= :"";
        switch(topint){
          case 0:{
            subStrPro="";
            break;
          }
          case 1:{

            subStrPro=hundreds[topint] ;
            break;
          }
          case 2:{
            subStrPro=hundreds[topint] ;
            break;
          }
          default:{
            subStrPro= basic[topint]+ hundreds[3]  ;
          }

        }


        String low = strnumsub.substring(2,3);
        // print(low)
            ;int lowint=int.parse(low);
        String mid = strnumsub.substring(1,2);
        // print(mid);
        int midint=int.parse(mid);
        if(int.parse(strnumsub.substring(1,3))>10 && int.parse(strnumsub.substring(1,3))<20){


          int specnum = int.parse(strnumsub.substring(1,3));
          switch(specnum){
            case 0:{
//           subStrPro="";
              break;
            }
            case 11:{

              subStrPro+=  (subStrPro.length>0?(" و " + sptens[1]):sptens[1] );
              break;
            }
            case 12:{
              subStrPro+= (subStrPro.length>0?(" و " + sptens[2]):sptens[2]) ;
              break;
            }
            default:{
              subStrPro+= (subStrPro.length>0?(" و " + basic[lowint]+sptens[3]):  basic[lowint]+sptens[3]) ;//basic[midint]+ tens[2]  ;
            }

          }


        }
        //11 12
        else{
          switch(lowint){
            case 0:{
//           subStrPro="";
              break;
            }
            case 1:{

              subStrPro+=(subStrPro.length>0?(" و " + units[lowint]):units[lowint] );
              break;
            }
            case 2:{
              subStrPro+=(subStrPro.length>0?(" و " + units[lowint]):units[lowint]) ;
              break;
            }
            case 8:{
              subStrPro+= (subStrPro.length>0?(" و " + basic[lowint]+"ي"+units[3]):  basic[lowint]+"ي"+units[3]) ;//basic[midint]+ tens[2]  ;

              break;
            }
            default:{
              subStrPro+=(subStrPro.length>0?(" و " + basic[lowint]+units[3]):  basic[lowint]+units[3]) ;//basic[midint]+ tens[2]  ;
            }

          }



          switch(midint){
            case 0:{
//           subStrPro="";
              break;
            }
            case 1:{

              subStrPro+=  (subStrPro.length>0?(" و " + tens[midint]):tens[midint] );
              break;
            }
            case 2:{
              subStrPro+= (subStrPro.length>0?(" و " + tens[midint]):tens[midint]) ;
              break;
            }
            default:{
              subStrPro+= (subStrPro.length>0?(" و " + basic[midint]+tens[3]):  basic[midint]+tens[3]) ;//basic[midint]+ tens[2]  ;
            }

          }

        }








        subStrPro += (ipr < 4? (' ' + (levelConvert[5-(ipr+1)])[(intSubSet>2 && intSubSet<11)?3:intSubSet>11?1:0]):'');
//      print(subStrPro);
//      print('ipr : '+ipr.toString());

      }




//     if(ipr>0){
//        result+=subStrPro;

//     }else{
      result=result.trim().isNotEmpty?
      subStrPro.trim().isNotEmpty?(result + " و "+ subStrPro):result
          :subStrPro.trim().isNotEmpty?subStrPro:"";
//     }

    }

    return result.trim();
  }
  static String repeateInsertCharAt(String originalString,  int r, String charToInsert) {
    // Check if the index is within the bounds of the string
    // Allowing index == originalString.length to append the character at the end
    // if (index < 0 || index > originalString.length) {
    //   return originalString; // Return the original string if index is out of bounds
    // }

    for(int i=0;i<r;++i){
      originalString +=charToInsert;
    }
    // Insert the character at the specified index
    return originalString;
  }
}

// print(convertNumberToArabic(2320));

//0 //احاد
//00//عشرات
//3//000//مئات
//0000//الاف
//00000//عشرات الالاف
//6//000000//مئات الالاف
//0000000//مليون
//00000000//عشرات الملاين
//9//000000000//مئات الملايين
//0000000000//مليار
//00000000000//عشرات المليارات
//12//000000000000//مئات المليارات
//0000000000000//ترليون
//00000000000000//عشرات الترليون
//15//000000000000000//مئات التلريلونات

// }

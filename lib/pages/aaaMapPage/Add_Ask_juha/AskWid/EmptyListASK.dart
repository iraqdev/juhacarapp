import 'dart:math';

import 'package:flutter/material.dart';
import 'package:juhacar/FunServices/AddASKFunServicesG.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:lottie/lottie.dart';
class EmptyListASK extends StatelessWidget {
    EmptyListASK({Key? key}) : super(key: key);
  List<String> ListJsnAna= [
    'Animation - 1729284949517.json',
    'Animation - 1729285088801.json',
    'Animation - 1729285093007.json',
    'Animation - 1729285095973.json',
    'Animation - 1729285128904.json',
    'Animation - 1729285209174.json',
    'Animation - 1729285209174 (1).json',
    'Animation - 1729285226989.json',
    'Animation - 1729285230974.json',
    'buscaronroad.json'
  ];
    // List of indexes to choose from
    final List<int> listChooses = [1, 2, 3, 4, 5, 7, 8];

    // // Generate a random index for the animation
    // int getRandomIndex() {
    //   final random = Random();
    //   return random.nextInt(listChooses.length);  // Return random index
    // }

    @override
    Widget build(BuildContext context) {
      // Get a random index to pick from the list
      final randomIndex =7;// getRandomIndex();

      return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(
          height: 82,
        ),
        // Image.asset(
        //   ImageLinksConstant.thoughtFulManIcon,
        //   height: 200,
        // ),
        Lottie.asset(
          'assets/jsonanam/${ListJsnAna[6]}',  // 1,2,3,4,5,7,8,//listChooses[randomIndex]
          // width: 200,  // Adjust the size as needed
          height: 200,
          fit: BoxFit.fill,
        ),
        const Text(
          "لا توجد أسئلة",
          style: TextStyle(color: Colors.grey, height: 2, fontSize: 20),
        ),
        TextButton(
            onPressed: () {
              CoreMainModel coreMainModel = new CoreMainModel.fromMap(CoreMainModel.staticToJsonID());
              coreMainModel.CoreOrAsk='ask';
              // AddADSFunServicesG(context,1,coreMainModel,false);
              AddASKFunServicesG(context,1,coreMainModel,false,'select','select','','AskStage');
            },
            child: const Text(
              "أنشئ سؤالا",
            )),
      ],
    );
  }
}

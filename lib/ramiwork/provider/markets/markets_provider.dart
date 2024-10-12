import 'package:flutter/cupertino.dart';

class MarketsProvider extends ChangeNotifier{


 bool isForYou=false;

 changeTabBarMarkets({isForYou}){

   this.isForYou=isForYou;
   notifyListeners();
 }

 int _tabbarSelect = 0;
 PageController _pageController = PageController();

 PageController get pageController => _pageController;

 int get tabbarSelect => _tabbarSelect;



 void changeTabbarSelect(int index) {
   print('change provider');
   _tabbarSelect = index;
   notifyListeners();

   // Delay the page animation until after the frame is built
   WidgetsBinding.instance.addPostFrameCallback((_) {
     if (_pageController.hasClients) {
       _pageController.animateToPage(
         index,
         duration: const Duration(milliseconds: 300),
         curve: Curves.easeInOut,
       );
     }
   });
 }





}
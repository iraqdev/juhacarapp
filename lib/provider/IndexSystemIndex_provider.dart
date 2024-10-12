// import 'package:flutter/material.dart';
// import 'package:juhacar/model/EIMSModel/AppItemModel.dart';
// import 'package:juhacar/model/EIMSModel/AppLayerViewModel.dart';
//
// class IndexSystemIndex_provider extends ChangeNotifier {
//
//
//
//
//   String _appNameToView="";
//   String get AppNameToView=>_appNameToView;
//
//   String _appNameToViewPar="";
//   String get AppNameToViewPar=>_appNameToViewPar;
//
//   AppItemModel _AppItemModelInView= new AppItemModel.fromMapID('', AppItemModel.staticToJsonID());
//   AppItemModel get AppItemModelInView => _AppItemModelInView;//new AppItemModel.fromMapID('', AppItemModel.staticToJsonID());
//
//   bool _AppInView = false;
//   bool get AppInView => _AppInView;
//
//   void setAppInView(bool appInView,String appNameToView,appNameToViewPar,[AppItemModel? appItemModelInView ]) {
//     this._AppInView=appInView;
//     this._appNameToView=appNameToView;
//
//     if(appItemModelInView!=null)
//     this._AppItemModelInView = appItemModelInView;
//
//     this._appNameToViewPar = appNameToViewPar;
//
//     notifyListeners();
//   }
//
//
//
//
//
//   final double widthWidStep1 = 200;
//   final double widthWidStep2 = 400;
//
//   int _showSysIndex = 2;
//
//   int get ShowSysIndex => _showSysIndex;
//
//   void setShowSysIndex(int showSysIndex, isFinsh) {
//     showSysIndex = this._showSysIndex - showSysIndex;
//     if (showSysIndex < 0) {
//       _showSysIndex = 2;
//       _widthDrawer = widthWidStep2;
//       _isFinsh = isFinsh;
//     } else {
//       _showSysIndex = showSysIndex;
//       if (_showSysIndex == 1) {
//         _widthDrawer = widthWidStep1;
//         _isFinsh = isFinsh;
//       } else {
//         _widthDrawer = 100;
//         _isFinsh = isFinsh;
//       }
//     }
//     notifyListeners();
//   }
//
//   // function to set view sys Index hiden when Enter To App
//   void setForceCloseShowSysIndex(int showSysIndex, isFinsh) {
//     _showSysIndex=0;
//     _widthDrawer = 100;
//     _isFinsh = isFinsh;
//     notifyListeners();
//   }
//
//   int _index_MenuIS = 0;
//
//   int get index_MenuIS => _index_MenuIS;
//
//   void setIndexMenuIS(int index_MenuIS) {
//     _index_MenuIS = index_MenuIS;
//     notifyListeners();
//   }
//
//   void clearIndexMenuIS() {
//     _index_MenuIS = 0;
//     notifyListeners();
//   }
//
//   //ISO
//   int _index_ISO = -1;
//   int get index_ISO => _index_ISO;
//   void setIndexMenuISO(int index_ISO) {
//     _index_ISO = index_ISO;
//     notifyListeners();
//   }
//
//   void clearIndexMenuISO() {
//     _index_ISO = 0;
//     notifyListeners();
//   }
//
// //CAMS
//   int _index_CAMS = -1;
//   int get index_CAMS => _index_CAMS;
//   void setIndexMenuCAMS(int index_CAMS) {
//     _index_CAMS = index_CAMS;
//     notifyListeners();
//   }
//
//   void clearIndexMenuCAMS() {
//     _index_CAMS = 0;
//     notifyListeners();
//   }
//
//   //System OverView
//   int _index_MenuSO = -1;
//   int get index_MenuSO => _index_MenuSO;
//   void setIndexMenuSO(int index_MenuSO) {
//     _index_MenuSO = index_MenuSO;
//     notifyListeners();
//   }
//
//   void clearIndexMenuSO() {
//     _index_MenuSO = 0;
//     notifyListeners();
//   }
//
//   double fixWidDra = 400;
//   double _widthDrawer = 400;
//   double get widthDrawer => _widthDrawer;
//
//   void setwidthDrawer(double widthDrawer, bool isFinsh) {
//     _widthDrawer = widthDrawer;
//     _isFinsh = isFinsh;
//     notifyListeners();
//   }
//
//   void clearwidthDrawer() {
//     _widthDrawer = widthWidStep2;
//     _isFinsh = true;
//     notifyListeners();
//   }
//
//   bool _isFinsh = true;
//   bool get isFinsh => _isFinsh;
//   void setisFinsh(bool isFinsh) {
//     _isFinsh = isFinsh;
//     notifyListeners();
//   }
//
//   void clearisFinsh() {
//     _isFinsh = true;
//     notifyListeners();
//   }
//
//   int _onHoverIS = -1;
//   int get onHoverIS => _onHoverIS;
//   void setonHoverIS(int onHoverIS) {
//     _onHoverIS = onHoverIS;
//     notifyListeners();
//   }
//
//   void clearonHoverIS() {
//     _onHoverIS = -1;
//     notifyListeners();
//   }
//
//   int _onHoverSO = -1;
//   int get onHoverSO => _onHoverSO;
//   void setonHoverSO(int onHoverSO) {
//     _onHoverSO = onHoverSO;
//     notifyListeners();
//   }
//
//   void clearonHoverSO() {
//     _onHoverSO = -1;
//     notifyListeners();
//   }
//
//   ///old
//
//   bool _vieweditFlage = false;
//
//   bool get vieweditFlage => _vieweditFlage;
//
//   void setVieweditFlage(bool vieweditFlage) {
//     _vieweditFlage = vieweditFlage;
//     notifyListeners();
//   }
//
//   void clearVieweditFlage() {
//     _vieweditFlage = false;
//     notifyListeners();
//   }
//
//   int _SysIndMoc = 0;
//   int get SysIndMoc => _SysIndMoc;
//
//   void setVieweditSysIndMoc(int SysIndMoc) {
//     _SysIndMoc = SysIndMoc;
//     notifyListeners();
//   }
//
//   void clearVieweditSysIndMoc() {
//     _SysIndMoc = 0;
//     notifyListeners();
//   }
//
//   //New Method To control Group
//
//   String _histGroup = "rkmKX7ukVUk05MYxcEs4";
//   String _currentGroup = "rkmKX7ukVUk05MYxcEs4";
//   String _nextGroup = "rkmKX7ukVUk05MYxcEs4";
//   String _haveNext = "non";
//
//   String get histGroup => _histGroup;
//
//   String get currentGroup => _currentGroup;
//
//   String get nextGroup => _nextGroup;
//
//
//   String get haveNext => _haveNext;
//
//
//
//   AppLayerViewModel _ForFordBackappLayerViewModel = new AppLayerViewModel.fromMapID('', AppLayerViewModel.staticToJsonID());
//   AppLayerViewModel get forFordBackappLayerViewModel =>   _ForFordBackappLayerViewModel;
//   setViewGroup(AppLayerViewModel appLayerViewModel) {
//     this._ForFordBackappLayerViewModel = appLayerViewModel;
//     this._histGroup = appLayerViewModel.CurrentGroup.toString();//histGroup;
//     this._currentGroup = appLayerViewModel.NextGroup.toString();
//     this._nextGroup = "";
//     this._haveNext = appLayerViewModel.HaveNext.toString();
// //new value
//     print('new value');
//    print( this._histGroup );
//     print( this._currentGroup );
//     print( this._nextGroup  );
//     print( this._haveNext );
//     notifyListeners();
//
//   }
//   setBaackWordViewGroup() {
//
//     this._histGroup = this._ForFordBackappLayerViewModel.CurrentGroup.toString();//histGroup;
//     this._currentGroup = this._ForFordBackappLayerViewModel.HistGroup.toString();
//     this._nextGroup = "";
//     this._haveNext = this._ForFordBackappLayerViewModel.HaveNext.toString();
// //new value
//     print('new value');
//     print( this._histGroup );
//     print( this._currentGroup );
//     print( this._nextGroup  );
//     print( this._haveNext );
//     notifyListeners();
//
//   }
// }

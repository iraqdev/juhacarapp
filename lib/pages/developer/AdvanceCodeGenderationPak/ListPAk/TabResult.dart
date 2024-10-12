import 'package:contained_tab_bar_view/contained_tab_bar_view.dart';
import 'package:flutter/material.dart';

import 'ListViewUserManagerPage.dart';
import 'ResPak/AbstacFetchProvider.dart';
import 'ResPak/GenerateDefApp/MainWorkStageFile.dart';
import 'ResPak/GenerateDefApp/addEditDataPAk/AddEditPak/MainAddEditPage.dart';
import 'ResPak/GenerateDefApp/addEditDataPAk/AddEditPak/SpicalAddEdit.dart';
import 'ResPak/GenerateDefApp/addEditDataPAk/AddEditUploadMainStage.dart';
import 'ResPak/GenerateDefApp/addEditDataPAk/uploadcompnents/DroppedFileWidget.dart';
import 'ResPak/GenerateDefApp/addEditDataPAk/uploadcompnents/mainuploadstage.dart';
import 'ResPak/GenerateDefApp/addEditDataPAk/uploadcompnents/uploadstage.dart';
import 'ResPak/GenerateDefApp/addEditDataPAk/uploadcompnents/viweStagePage.dart';
import 'ResPak/GenerateDefApp/mainViewDataPAk/ListViewDataGenV2Page.dart';
import 'ResPak/GenerateDefApp/mainViewDataPAk/ListViewDataGenV3Page.dart';
import 'ResPak/GenerateDefApp/mainViewDataPAk/MainViewDataAndSearchPage.dart';
import 'ResPak/GenerateDefApp/mainViewDataPAk/TitleAboveGener.dart';
import 'ResPak/ModelDartViewSection.dart';
import 'ResPak/NodejsModelViewSection.dart';
import 'ResPak/SQLScripteViewSection.dart';

class TabResult extends StatelessWidget {
    TabResult({Key? key}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    // TabController _tabController = TabController(length: 11, vsync: this);
    return


        Container(
          height: 1000,
          width: double.infinity,
      child:
      ContainedTabBarView(

        tabs: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text('Structure'),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text('NodeJS Model'),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text('SQL Script'),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text('Model Dart'),
          ),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text('ProviderDataBaseAbstrack'),
          ),


          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text('MainWorkStageFile'),
          ),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text('AddEditUploadMainStage'),
          ),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text('MainAddEditPage'),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text('AddEditSpicalUploadMainStage'),
          ),
          //GenerateMainSpicaleAddEditPage
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text('DroppedFileWidget'),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text('mainuploadstage'),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text('uploadstage'),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text('viweStagePage'),
          ),



          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text('ListViewDataGenPage V2'),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text('ListViewDataGenPage V3'),
          ),
          //GenerateListViewDataV3Page
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text('MainViewDataAndSearchPage'),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text('TitleAboveGener'),
          )
        ],
        tabBarProperties: TabBarProperties(
          isScrollable: true,
          width: double.infinity,
          height: 90,
          padding: EdgeInsets.all(  8),
          background: Container(
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.all(Radius.circular(8.0)),
              // boxShadow: [
              //   BoxShadow(
              //     color: Colors.black.withOpacity(0.4),
              //     spreadRadius: 0.5,
              //     blurRadius: 2,
              //     offset: Offset(1, -1),
              //   ),
              // ],
            ),
          ),
          position: TabBarPosition.top,
          alignment: TabBarAlignment.end,
          indicatorColor: Colors.transparent,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.grey[400],
        ),
        views:
        [
          ListViewUserManagerPage(),
          NodejsModelViewSection(),
          SQLScripteViewSection(),
          ModelDartViewSection(),
          AbstacFetchProvider(),


          MainWorkStageFile(),

          MainAddEditUploadMainStage(),

          GenerateMainAddEditPage(),
          GenerateMainSpicaleAddEditPage(),
          GenerateDroppedFileWidget(),
          Genratemainuploadstage(),
          Generateuploadstage(),
          GenertaeviweStagePage(),


          GenerateListViewDataV2Page(),
          GenerateListViewDataV3Page(),
          GenerateMainViewDataAndSearchPage(),
          GenerateTitleAboveGener(),
        ],
        onChange: (index) => print(index),
      )
        );
  }
}

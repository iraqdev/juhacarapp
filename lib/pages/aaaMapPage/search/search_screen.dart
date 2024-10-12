import 'package:flutter/material.dart';
import 'package:juhacar/pages/aaaMapPage/search/widget/categroy_search_widget.dart';
import 'package:juhacar/pages/aaaMapPage/search/widget/old_search_widget.dart';
import 'package:juhacar/pages/aaaMapPage/search/widget/search_tabbar_widget.dart';
import 'package:juhacar/pages/aaaMapPage/search/widget/searchappbar_widget.dart';
import 'package:juhacar/provider/search_provider.dart';
// import 'package:juhacar/ramiwork/screen/search/widget/categroy_search_widget.dart';
// import 'package:juhacar/ramiwork/screen/search/widget/old_search_widget.dart';
// import 'package:juhacar/ramiwork/screen/search/widget/search_tabbar_widget.dart';
// import 'package:juhacar/ramiwork/screen/search/widget/searchappbar_widget.dart';

import 'package:provider/provider.dart';


class SearchScreen extends StatefulWidget {
  const SearchScreen({Key? key}) : super(key: key);

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.07,
          ),
          const SearchAppBar(),
          const SearchTabBar(),
          Consumer<SearchProvider>(builder: (context, searchProvider, child) {
            return (searchProvider.isCategory)?const CategorySearch(): const OldSearch();
          },)



        ],
      ),
    );
  }
}




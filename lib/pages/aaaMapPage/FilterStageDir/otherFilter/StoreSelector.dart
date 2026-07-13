import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/MyToFromServer/addQuery.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/provider/dataBaseProvider.dart';
import 'package:provider/provider.dart';
import 'package:juhacar/provider/fillter_provider.dart';
import 'package:juhacar/model/juhacarModels/StoresModel.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'dart:async';
class StoreSelector extends StatefulWidget {
  final Function(BuildContext) onSubmitSearch; // Receive the function from the parent
  final double widthParent; // Pass the width dynamically

  StoreSelector({required this.onSubmitSearch, required this.widthParent});

  @override
  _StoreSelectorState createState() => _StoreSelectorState();
}

class _StoreSelectorState extends State<StoreSelector> {
  List<StoresModel> _storesList = [];
  String _selectedStore = '';
  bool _isLoading = false;
  late MyUsersApp_Provider myUsersApp_Provider;

  // Completer to handle asynchronous operation
  Completer<void>? _fetchStoresCompleter;

  @override
  void initState() {
    super.initState();
    myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
    _fetchStores("");
  }

  // Future<void> _fetchStores(String searchText) async {
  //   if (_fetchStoresCompleter != null && !_fetchStoresCompleter!.isCompleted) {
  //     // Cancel previous fetch if still running
  //     return;
  //   }
  //
  //   // Initialize new completer
  //   _fetchStoresCompleter = Completer<void>();
  //
  //   setState(() {
  //     _isLoading = true;
  //   });
  //
  //   // Simulate API call to get stores
  //   List<SearchDynModel> searchExpr = [];
  //   if (searchText.isNotEmpty) {
  //     SearchDynModel sdm = addToTextExpr(
  //       nameF: StoresModel.TitleStoreFN(),
  //       typeF: 'string',
  //       haveRange: false,
  //       opr1: 'LIKE',
  //       valueF1: '%$searchText%',
  //       opr2: '',
  //       valueF2: '',
  //     );
  //     searchExpr = [sdm];
  //   }
  //
  //   try {
  //     final fetchedStores = await _getStoresFromDatabase(searchExpr);
  //     if (_fetchStoresCompleter!.isCompleted) return; // If the task was canceled, do nothing
  //
  //     setState(() {
  //       _storesList = fetchedStores;
  //       _isLoading = false;
  //     });
  //   } finally {
  //     _fetchStoresCompleter!.complete();
  //   }
  // }
  Future<void> _fetchStores(String searchText) async {
    // Ensure widget is still mounted before proceeding
    if (!mounted) return;

    setState(() {
      _isLoading = true;
    });

    try {
      // Prepare the search query for fetching stores
      List<SearchDynModel> searchExpr = [];

      if (searchText.isNotEmpty) {
        SearchDynModel sdm = addToTextExpr(
          nameF: StoresModel.TitleStoreFN(), // Filter by store title
          typeF: 'string',
          haveRange: false,
          opr1: 'LIKE', // Use LIKE operator to find matching titles
          valueF1: '%$searchText%', // Match any store title containing the search text
          opr2: '',
          valueF2: '',
        );
        searchExpr = [sdm];
      }

      // Fetch stores asynchronously from the database
      final fetchedStores = await _getStoresFromDatabase(searchExpr);

      // After the async operation, check again if the widget is still mounted
      if (!mounted) return;

      // Update the state with the fetched stores
      setState(() {
        _storesList = fetchedStores;
      });
    } catch (e) {
      // Handle errors if needed
      print(e.toString());
    } finally {
      // Reset loading state regardless of success or failure
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<List<StoresModel>> _getStoresFromDatabase(List<SearchDynModel> searchExpr) async {
    try {
      final result = await dataBaseProvider().getStoresModelServiceFutureListDynSerch(
          '\"Index\" ASC', 0, 10, '', searchExpr, myUsersApp_Provider.userApp.token.toString());
      return result["lu"] as List<StoresModel>;
    } catch (e) {
      print(e);
      return [];
    }
  }

  @override
  void dispose() {
    // Cancel the asynchronous operation in progress
    _fetchStoresCompleter?.complete(); // Ensure the operation is completed
    super.dispose();
  }

  void _onStoreSelected(StoresModel store) {
    // Get the FilterProvider
    FilterProvider filterProvider = Provider.of<FilterProvider>(context, listen: false);
    final existingFilter = filterProvider.otherExpr.firstWhereOrNull((test)=>test.nameF==CoreMainModel.StoreIdFN());


// && existingFilter.valueF1 == governorates[index]
    if (existingFilter != null) {
      // Remove the filter if the same status is tapped again
      filterProvider.removeByObject(existingFilter);
    }
    // Create a search expression for filtering by StoreId
    List<SearchDynModel> searchExpr = [];

    SearchDynModel storeFilter = addToTextExpr(
      nameF: CoreMainModel.StoreIdFN(), // Assuming you are filtering by StoreId in CoreMainModel
      typeF: 'string',
      haveRange: false,
      opr1: '=',
      valueF1: store.id,
      opr2: '',
      valueF2: '',
    );

    searchExpr.add(storeFilter);
    List<DeclareBasicField> listDeclareBasicField =[];
    listDeclareBasicField.add(new DeclareBasicField(typeProperty:CoreMainModel.StoreIdFN(),idProperty: store.id.toString(),titleProperty: store.TitleStore.toString(),Lock:false,indexProperty:0 ));
    // Update the filters in the FilterProvider
    // Set the filter in the FilterProvider
    filterProvider.setOtherExpr(0, searchExpr, listDeclareBasicField);
    // Call the search function passed from the parent
    widget.onSubmitSearch(context);
    Navigator.pop(context);
    // Optionally trigger a search or any action here
    // _searchCorBySubmit(context);
  }

  @override
  Widget build(BuildContext context) {
    return
      SafeArea(
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Column(
          mainAxisSize: MainAxisSize.min,  // Adjust size to content
          children: [
            // Custom Header Instead of AppBar
            SizedBox(height: 70,),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
              decoration: BoxDecoration(
                color: Colors.blueAccent,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'اختر المتجر',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.clear, color: Colors.white),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
            ),
            Autocomplete<StoresModel>(
              optionsBuilder: (TextEditingValue value) {
                if (value.text.isEmpty) {
                  return const Iterable<StoresModel>.empty();
                } else {
                  _fetchStores(value.text);
                  return _storesList.where((store) =>
                      store.TitleStore!.toLowerCase().contains(value.text.toLowerCase()));
                }
              },
              fieldViewBuilder: (context, controller, focusNode, onEditingComplete) {
                return TextField(

                  controller: controller,
                  focusNode: focusNode,
                  decoration: InputDecoration(
                    labelText: ' اكتب اسم المتجر ',
                    suffixIcon: _isLoading
                        ? Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: CircularProgressIndicator(),
                    )
                        : Icon(Icons.search),
                    filled: true, // Enables the filled property to apply the color
                    fillColor: Colors.white, // Set the background color inside the input field

                  ),
                );
              },
              optionsViewBuilder: (context, onSelected, options) {
                return Align(
                  alignment: Alignment.topCenter,
                  child: Material(
                    elevation: 4.0,
                    child: Container(
                      width: widget.widthParent, // Specify custom width here
                      color: Colors.white,
                      child: ListView.builder(
                        padding: EdgeInsets.all(8.0),
                        itemCount: options.length,
                        itemBuilder: (BuildContext context, int index) {
                          final StoresModel store = options.elementAt(index);
                          return GestureDetector(
                            onTap: () {
                              onSelected(store);
                            },
                            child: Container(
                              padding: EdgeInsets.all(8.0),
                              decoration: BoxDecoration(
                                border: Border(bottom: BorderSide(color: Colors.grey)),
                              ),
                              child: Row(
                                children: [

                                  CircleAvatar(
                                    backgroundColor: Colors.black,
                                    backgroundImage:
                                    store.StroeLogoImg != null?
                                    Image.network(
                                      // '${firebaseUploadPublicUrl("thumbnail" + coreMainModel.UserOrStore=='store'?coreMainModel.StoreImgLogo!.filename.toString():coreMainModel.UserImg!.filename.toString())}',
                                      '${firebaseUploadThumbnailPublicUrl(store.StroeLogoImg!.filename.toString())}',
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
                                      // fit: BoxFit.contain,
                                      errorBuilder: (context,
                                          exception,
                                          stackTrack) =>
                                          Icon(
                                            Icons.error,
                                            size: 32,
                                          ),
                                      // height: 114,
                                      // width: 114,
                                      // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
                                      headers: {
                                        'Content-Type':
                                        'application/json; charset=UTF-8',
                                        'x-auth-token':
                                        myUsersApp_Provider
                                            .userApp.token
                                            .toString(),
                                      },
                                    ).image
                                    : AssetImage('assets/juhacarimg/icon128.png') as ImageProvider,
                                    radius: 40,
                                  )
                                  ,
                                  SizedBox(width: 10),
                                  // Store name
                                  Expanded(
                                    child: Text(
                                     '${ store.TitleStore!}\n${ store.DepartmentActive!}\n${ store.StoreGovernorate!}',
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: Colors.black, // Adjust text color
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                );
              },
              onSelected: (StoresModel store) {
                setState(() {
                  _selectedStore = store.TitleStore!;
                });
                _onStoreSelected(store);
              },
            ),

            SizedBox(height: 20),
            if (_selectedStore.isNotEmpty)
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  'Selected Store: $_selectedStore',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            Expanded(
              child: Container(
                color: Colors.white,
                child: ListView.builder(

                  itemCount: _storesList.length,
                  itemBuilder: (context, index) {
                    final store = _storesList[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child:
                      ListTile(

                        leading: CircleAvatar(
                          backgroundColor: Colors.black,
                          backgroundImage:
                          Image.network(
                            // '${firebaseUploadPublicUrl("thumbnail" + coreMainModel.UserOrStore=='store'?coreMainModel.StoreImgLogo!.filename.toString():coreMainModel.UserImg!.filename.toString())}',
                            '${firebaseUploadThumbnailPublicUrl(store.StroeLogoImg!.filename.toString())}',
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
                            // fit: BoxFit.contain,
                            errorBuilder: (context,
                                exception,
                                stackTrack) =>
                                Icon(
                                  Icons.error,
                                  size: 32,
                                ),
                            // height: 114,
                            // width: 114,
                            // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
                            headers: {
                              'Content-Type':
                              'application/json; charset=UTF-8',
                              'x-auth-token':
                              myUsersApp_Provider
                                  .userApp.token
                                  .toString(),
                            },
                          ).image,
                          radius: 40,
                        ),
                        title: Text( '${ store.TitleStore!}\n${ store.DepartmentActive!}\n${ store.StoreGovernorate!}'),
                        onTap: () {
                          _onStoreSelected(store);
                        },
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
                  ),
        ),
      );

  }
}

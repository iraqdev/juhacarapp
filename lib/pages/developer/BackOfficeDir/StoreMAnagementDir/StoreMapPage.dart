import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:juhacar/MyToFromServer/addQuery.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/provider/GStoreListManagement.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:juhacar/responsive.dart';
import 'package:provider/provider.dart';
import 'package:juhacar/model/juhacarModels/StoresModel.dart';

class StoreMapPage extends StatefulWidget {
  const StoreMapPage({Key? key}) : super(key: key);

  @override
  _StoreMapPageState createState() => _StoreMapPageState();
}

class _StoreMapPageState extends State<StoreMapPage> {
  late GoogleMapController _mapController;
  final TextEditingController _searchController = TextEditingController();
  GStoreListManagement_provider _gStoreListManagement =
      GStoreListManagement_provider();
  MapType _currentMapType = MapType.normal;
  LatLng? _currentLocation;
  String dateTimeKey = DateTime.now().millisecondsSinceEpoch.toString();
  String token = '';
  late MyUsersApp_Provider myUsersApp_Provider;
  @override
  void initState() {
    super.initState();
    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    token = myUsersApp_Provider.userApp.token.toString();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      getLikeData('');
      _getCurrentLocation();
    });
  }

  Future<void> _getCurrentLocation() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.whileInUse ||
        permission == LocationPermission.always) {
      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);
      _currentLocation = LatLng(position.latitude, position.longitude);

      if (_currentLocation != null) {
        _mapController.animateCamera(
          CameraUpdate.newCameraPosition(
            CameraPosition(
              target: _currentLocation!,
              zoom: 15,
            ),
          ),
        );
      }
    } else {
      print("Location permission denied.");
    }
  }

  getLikeData(String textSearch) {
    if (textSearch.isNotEmpty) {
      SearchDynModel sdm = addToTextExpr(
        nameF: StoresModel.TitleStoreFN(),
        typeF: 'string',
        haveRange: false,
        opr1: 'SIMILARITY',
        valueF1: '$textSearch',
        opr2: '',
        valueF2: '',
      );
      _gStoreListManagement.getData(
          context, "", false, "", [sdm], [], [], 'ASC');
    } else {
      _gStoreListManagement.getData(context, "", false, "", [], [], [], 'ASC');
    }
  }

  void _toggleMapType() {
    setState(() {
      _currentMapType = _currentMapType == MapType.normal
          ? MapType.satellite
          : MapType.normal;
    });
  }

  void _goToMyLocation() {
    if (_currentLocation != null) {
      _mapController.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(
            target: _currentLocation!,
            zoom: 15,
          ),
        ),
      );
    }
  }

  void _goToStoreLocation(LatLng position) {
    _mapController.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(
          target: position,
          zoom: 15,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height - 200, // Adjust height
      child: Stack(
        children: [
          GoogleMap(
            onMapCreated: (controller) {
              _mapController = controller;
              if (_currentLocation != null) {
                _mapController.animateCamera(
                  CameraUpdate.newCameraPosition(
                    CameraPosition(
                      target: _currentLocation!,
                      zoom: 15,
                    ),
                  ),
                );
              }
            },
            initialCameraPosition: const CameraPosition(
              target: LatLng(37.4219983, -122.084),
              zoom: 14,
            ),
            mapType: _currentMapType,
            markers: _createMarkers(
                _gStoreListManagement.localDataStoresModel, context),
            myLocationEnabled: true, // Show user location
            myLocationButtonEnabled: false, // Hide default location button
          ),
          // Positioned search bar at the top
          Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: SearchMarketsWidget(
                onSearch: getLikeData,
              )),
          // Positioned "Go to My Location" button
          Positioned(
            bottom: 20,
            right: 20,
            child: FloatingActionButton(
              onPressed: _goToMyLocation,
              child: const Icon(Icons.my_location),
            ),
          ),
          Positioned(
            left: 0,
            top: 100,
            child: Consumer<GStoreListManagement_provider>(
              builder: (context, storeProvider, child) {
                if (storeProvider.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                // Add the ItemGroupListView here
                return ItemGroupListView(
                  key: ValueKey(dateTimeKey),
                  token: token,
                  storesList: storeProvider.localDataStoresModel,
                  onStoreTap: (store) {
                    // When a store card is tapped, go to its location on the map
                    _goToStoreLocation(LatLng(
                        store.StroeGPSlatitude!, store.StroeGPSlongitude!));
                  },
                );
              },
            ),
          )
        ],
      ),
    );
  }

  Set<Marker> _createMarkers(List<StoresModel> stores, BuildContext context) {
    return stores.map((store) {
      return Marker(
        markerId: MarkerId(store.id.toString()),
        position: LatLng(store.StroeGPSlatitude!, store.StroeGPSlongitude!),
        icon: BitmapDescriptor.defaultMarker, // Customize this if needed
        onTap: () => _showStoreInfoCard(store),
      );
    }).toSet();
  }

  void _showStoreInfoCard(StoresModel store) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                store.TitleStore ?? "No Title",
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              Text(store.StroeAddress ?? "No Address"),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text("View Details"),
              ),
            ],
          ),
        );
      },
    );
  }
}

class SearchMarketsWidget extends StatefulWidget {
  final Function(String)? onSearch; // Add a callback function for search

  const SearchMarketsWidget({Key? key, this.onSearch}) : super(key: key);

  @override
  _SearchMarketsWidgetState createState() => _SearchMarketsWidgetState();
}

class _SearchMarketsWidgetState extends State<SearchMarketsWidget> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 18),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Container(
          height: 44,
          margin: const EdgeInsets.only(top: 10),
          decoration: BoxDecoration(
            border: Border.all(color: ColorsConstant.graniteGray2, width: 0.5),
            borderRadius: BorderRadius.circular(70),
            color: Colors.white,
          ),
          child: TextFormField(
            controller:
                _searchController, // Link the controller to the text field
            decoration: InputDecoration(
              enabled: true,
              border: InputBorder.none,
              hintText: 'البحث في المتجر',
              hintStyle: TextStyle(color: ColorsConstant.graniteGray2),
              contentPadding: const EdgeInsets.symmetric(vertical: 8),
              prefixIcon: Container(
                padding: const EdgeInsets.all(10),
                child: SvgPicture.asset(ImageLinksConstant.storeIcon,
                    fit: BoxFit.fitHeight),
              ),
              suffixIcon: GestureDetector(
                onTap: () {
                  String searchText = _searchController.text.trim();
                  if (widget.onSearch != null) {
                    widget.onSearch!(searchText); // Call the callback function
                  }
                },
                child: Container(
                  padding: const EdgeInsets.all(10),
                  child: SvgPicture.asset(ImageLinksConstant.searchIcon,
                      fit: BoxFit.fitHeight),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ItemGroupListView extends StatelessWidget {
  final List<StoresModel> storesList;
  final Function(StoresModel) onStoreTap;
  final String token;
  ItemGroupListView(
      {Key? key,
      required this.storesList,
      required this.onStoreTap,
      required this.token})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: !Responsive.isMobile(context)
          ? (MediaQuery.of(context).size.width / 3)
          : MediaQuery.of(context).size.width,
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: storesList.length,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          final store = storesList[index];
          return GestureDetector(
            onTap: () {
              onStoreTap(store); // Call the callback when tapped
            },
            child: Card(
              elevation: 5,
              shadowColor: Colors.black26,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  gradient: LinearGradient(
                    colors: [
                      Colors.white,
                      Colors.grey[100]!,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: Image.asset(
                                      'assets/icons/crownslore.png')),
                              SizedBox(
                                  height: MediaQuery.of(context).size.height *
                                      0.02),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  RatingBar.builder(
                                    initialRating: 4.5,
                                    minRating: 1,
                                    direction: Axis.horizontal,
                                    allowHalfRating: true,
                                    itemCount: 5,
                                    itemSize: 20,
                                    itemPadding: const EdgeInsets.symmetric(
                                        horizontal: 1.0),
                                    unratedColor: ColorsConstant.graniteGray3,
                                    ignoreGestures: true,
                                    itemBuilder: (context, _) => Icon(
                                      Icons.star,
                                      color: ColorsConstant.yellow,
                                    ),
                                    onRatingUpdate: (rating) {},
                                  ),
                                  const SizedBox(width: 5),
                                  Text(
                                    "(234)",
                                    textDirection: TextDirection.rtl,
                                    style: TextStyle(
                                      color: ColorsConstant.graniteGray2,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Container(
                            height: 80,
                            width: 80,
                            decoration: BoxDecoration(
                              color: Colors.grey[300],
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black26,
                                  blurRadius: 8,
                                  offset: Offset(2, 2),
                                ),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.network(
                                '${firebaseUploadPublicUrl(storesList[index].StroeLogoImg!.filename.toString())}',
                                loadingBuilder: (BuildContext context,
                                    Widget child,
                                    ImageChunkEvent? loadingProgress) {
                                  if (loadingProgress == null) {
                                    return child;
                                  }
                                  return Center(
                                    child: CircularProgressIndicator(
                                      value:
                                          loadingProgress.expectedTotalBytes !=
                                                  null
                                              ? loadingProgress
                                                      .cumulativeBytesLoaded /
                                                  loadingProgress
                                                      .expectedTotalBytes!
                                              : null,
                                    ),
                                  );
                                },
                                fit: BoxFit.cover,
                                errorBuilder:
                                    (context, exception, stackTrack) => Icon(
                                  Icons.error,
                                  size: 32,
                                ),
                                // height: 114,
                                height: 80,
                                width: 80,
                                // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
                                headers: {
                                  'Content-Type':
                                      'application/json; charset=UTF-8',
                                  'x-auth-token': token.toString(),
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            storesList[index].TitleStore.toString(),
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: ColorsConstant.blue,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          const SizedBox(height: 5),
                          Text(
                            "${storesList[index].DepartmentActive.toString()} . ${storesList[index].StoreGovernorate.toString()}",
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Container(
                        height: 40,
                        alignment: Alignment.center,
                        width: double.infinity,
                        margin: EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          color: ColorsConstant.blue,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Text(
                          'معاينة',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// class ItemGroupListView extends StatelessWidget {
//   final List<StoresModel> storesList;
//   final Function(StoresModel) onStoreTap;
//
//   ItemGroupListView({Key? key, required this.storesList, required this.onStoreTap}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       width: (MediaQuery.of(context).size.width / 3),
//       child: ListView.builder(
//         shrinkWrap: true,
//         itemCount: storesList.length,
//         itemBuilder: (context, index) {
//           final store = storesList[index];
//           return GestureDetector(
//             onTap: () {
//               onStoreTap(store); // Call the callback when tapped
//             },
//             child: Card(
//               elevation: 5,
//               shadowColor: Colors.black26,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(15),
//               ),
//               margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//               child: Container(
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(15),
//                   gradient: LinearGradient(
//                     colors: [
//                       Colors.white,
//                       Colors.grey[100]!,
//                     ],
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                   ),
//                 ),
//                 child: Column(
//                   children: [
//                     Padding(
//                       padding: const EdgeInsets.all(8.0),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         crossAxisAlignment: CrossAxisAlignment.center,
//                         children: [
//                           Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               SizedBox(
//                                 height: 20,
//                                 width: 20,
//                                 child: Image.asset('assets/icons/crownslore.png'),
//                               ),
//                               SizedBox(height: MediaQuery.of(context).size.height * 0.02),
//                               Row(
//                                 children: [
//                                   const Icon(Icons.star, color: Colors.amber),
//                                   const SizedBox(width: 5),
//                                   Text(
//                                     "(234)",
//                                     textDirection: TextDirection.rtl,
//                                     style: TextStyle(
//                                       color: Colors.grey[600],
//                                       fontSize: 14,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
//                           Column(
//                             crossAxisAlignment: CrossAxisAlignment.end,
//                             children: [
//                               Text(
//                                 store.TitleStore ?? "No Title",
//                                 style: TextStyle(
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 18,
//                                   color: Colors.blue,
//                                 ),
//                               ),
//                               const SizedBox(height: 5),
//                               Text(
//                                 "${store.DepartmentActive.toString()} . ${store.StoreGovernorate.toString()}",
//                                 style: TextStyle(
//                                   fontSize: 14,
//                                   color: Colors.grey[600],
//                                 ),
//                               ),
//                             ],
//                           ),
//                           Container(
//                             height: 80,
//                             width: 80,
//                             decoration: BoxDecoration(
//                               color: Colors.grey[300],
//                               borderRadius: BorderRadius.circular(10),
//                               boxShadow: const [
//                                 BoxShadow(
//                                   color: Colors.black26,
//                                   blurRadius: 8,
//                                   offset: Offset(2, 2),
//                                 ),
//                               ],
//                             ),
//                             child: ClipRRect(
//                               borderRadius: BorderRadius.circular(10),
//                               child: Image.network(
//                                 'https://carwow-uk-wp-3.imgix.net/18015-MC20BluInfinito-scaled-e1666008987698.jpg',
//                                 fit: BoxFit.cover,
//                                 height: 80,
//                                 width: 80,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 20.0),
//                       child: Container(
//                         height: 40,
//                         alignment: Alignment.center,
//                         width: double.infinity,
//                         margin: const EdgeInsets.symmetric(vertical: 10),
//                         decoration: BoxDecoration(
//                           color: Colors.blue,
//                           borderRadius: BorderRadius.circular(10),
//                         ),
//                         child: const Text(
//                           'معاينة',
//                           style: TextStyle(
//                             color: Colors.white,
//                             fontWeight: FontWeight.bold,
//                             fontSize: 16,
//                           ),
//                         ),
//                       ),
//                     ),
//                     const Divider(thickness: 1),
//                   ],
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

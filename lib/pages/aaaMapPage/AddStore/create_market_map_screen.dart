//create_market_map_screen
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:juhacar/model/juhacarModels/StoresModel.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/GlobalKeyStatusForm_Provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:provider/provider.dart';
import 'package:geolocator/geolocator.dart';
//https://www.youtube.com/watch?v=9v44lAagZCI
//https://medium.com/@fernnandoptr/how-to-get-users-current-location-address-in-flutter-geolocator-geocoding-be563ad6f66a
//get location
//open map in flutter
//https://codelabs.developers.google.com/codelabs/google-maps-in-flutter#2
//https://www.youtube.com/watch?v=LnZyorDeLmQ
//https://medium.com/@hello_chirag/integrating-google-maps-in-a-flutter-app-a-step-by-step-guide-8f1e2cc4fcc0
//https://www.youtube.com/watch?v=EYcslTjRqCY     set image in marker
//lunch whatsaap mobile
//https://www.youtube.com/watch?v=gU7ZxYN03fU
class CompoModel {
  String id;
  String name;
  @override
  String toString() {
    return '$id $name';
  }

  CompoModel(this.id, this.name);
}


class CreateMarketMapScreen extends StatefulWidget {
  const CreateMarketMapScreen({Key? key}) : super(key: key);

  @override
  State<CreateMarketMapScreen> createState() =>
      _CreateMarketMapScreenState();
}

class _CreateMarketMapScreenState extends State<CreateMarketMapScreen>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  final TextEditingController _StoresLocation=TextEditingController();



  final GlobalKey<FormState> keyFS = GlobalKey<FormState>();
  late MyUsersApp_Provider myUsersApp_Provider;
  late GeneralProvider_provider generalProvider;
  late GSpecialLocalDataProvider gSpecialLocalDataProvider;
  late StoresModel storeModel = StoresModel.fromMap(StoresModel.staticToJsonID());
  late GlobalKeyStatusForm_Provider globalKeyStatusForm_Provider ;

  int AddEditMode=0;
  @override
  void initState() {
    super.initState();

    myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
    generalProvider = Provider.of<GeneralProvider_provider>(context, listen: false);
    globalKeyStatusForm_Provider = Provider.of<GlobalKeyStatusForm_Provider>(context, listen: false);
    gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    storeModel = StoresModel.fromMap(generalProvider.storesModel.toJsonID());

    AddEditMode = generalProvider.viewStoresModelAddEdit;
    checkStatus();

  }

  Future<void> checkStatus()async {
    Future.delayed(Duration(milliseconds: 500),(){
      if(AddEditMode==1
      //    &&_StoresMob.text.isNotEmpty &&_StoresFB.text.isNotEmpty &&_StoresGovernorate.text.isNotEmpty
      ){
        globalKeyStatusForm_Provider.setKeyFormStateGK(true);
      }
      _getCurrentPosition();
    });

  }



  String? _currentAddress;
  Position? _currentPosition;
  late GoogleMapController mapController;

  LatLng _center =  LatLng(33.30174467201284, 44.43702981045322);

  void _onMapCreated(GoogleMapController controller) {
    mapController = controller;
  }

  Future<bool> _handleLocationPermission() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('Location services are disabled. Please enable the services')));
      return false;
    }
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Location permissions are denied')));
        return false;
      }
    }
    if (permission == LocationPermission.deniedForever) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('Location permissions are permanently denied, we cannot request permissions.')));
      return false;
    }
    return true;
  }
  Future<void> _getCurrentPosition() async {
    final hasPermission = await _handleLocationPermission();
    if (!hasPermission) return;

    await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high)
        .then((Position position) {
      setState(() => _currentPosition = position);
      _center =LatLng(_currentPosition!.latitude, _currentPosition!.longitude);

      if(storeModel.StroeGPSlongitude!=null && storeModel.StroeGPSlongitude != 0){

        //LatLng
        _handleTap(LatLng(storeModel.StroeGPSlatitude!.toDouble(),storeModel.StroeGPSlongitude!.toDouble()));
      }else{
        mapController.animateCamera(CameraUpdate.newLatLngZoom(LatLng(_currentPosition!.latitude, _currentPosition!.longitude), 14));
      }

    }).catchError((e) {
      debugPrint(e);
    });
  }
  // Future<void> _getAddressFromLatLng(Position position) async {
  //   await placemarkFromCoordinates(
  //       _currentPosition!.latitude, _currentPosition!.longitude)
  //       .then((List<Placemark> placemarks) {
  //     Placemark place = placemarks[0];
  //     setState(() {
  //       _currentAddress =
  //       '${place.street}, ${place.subLocality},
  //       ${place.subAdministrativeArea}, ${place.postalCode}';
  //     });
  //   }).catchError((e) {
  //     debugPrint(e);
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    super.build(context);  // ← don’t forget this!
    return
      Form(
        onChanged: () {
          setState(() {
            print('from form ${keyFS.currentState!.validate()}');
            globalKeyStatusForm_Provider.setKeyFormStateGK(keyFS.currentState!.validate());

            if(AddEditMode==1){
              storeModel.photoF = generalProvider.storesModel.photoF;
            }




            generalProvider.setViewStoresModelAddEdit(AddEditMode, storeModel);

          });
        },
        // <-- Add this widget. (Don't forget to close it!)
        autovalidateMode: AutovalidateMode.onUserInteraction, // <-- Add this line
        key: keyFS, //

        child: Column(
          children: [
            const SizedBox(
              height: 32,
            ),
       
            const TextTitleDescription(title:  "إضافة موقع جغرافي",description: "إضافة الموقع تسهل للزبائن الوصول الى متجرك"),
            const SizedBox(height: 10,),
            SizedBox(
              height:400,

              child: GoogleMap(
                onMapCreated: _onMapCreated,
                initialCameraPosition: CameraPosition(
                  target: _center,
                  zoom: 11.0,
                ),
                // on below line setting user location enabled.
                myLocationEnabled: true,
                myLocationButtonEnabled: true,
                // androidUseSurfaceView: true,
                //   useAndroidViewSurface:false,
                compassEnabled: true,
                mapType: MapType.normal,
                markers:Set.from(myMarker),
                // {
                //     Marker(
                //     markerId: MarkerId('Sydney'),
                //     position: _center,
                //   )
                // },
                // onCameraMove: _onCameraMove,
                onTap: _handleTap
              ),
            ),
            const SizedBox(height: 10,),
            TextPointViewDescription(hint: 'اضغط على الخريطة لتحديد موقع متجرك', tappedMarker:_center)


          ],
        ),
      );
  }

  List<Marker> myMarker =[];
  //LatLng
  _handleTap(LatLng tappedPoint){

    setState(() {
      // myMarker.clear();
      myMarker = [];
      myMarker.add(
            Marker(
            markerId: MarkerId(tappedPoint.toString()),
            position: tappedPoint,
          )
      );
      _center =LatLng(tappedPoint.latitude, tappedPoint.longitude);

      mapController.animateCamera(CameraUpdate.newLatLngZoom(LatLng(tappedPoint.latitude, tappedPoint.longitude), 16));
      globalKeyStatusForm_Provider.setKeyFormStateGK(true);
      storeModel.StroeGPSlatitude = tappedPoint.latitude;
      storeModel.StroeGPSlongitude = tappedPoint.longitude;
      storeModel.photoF = generalProvider.storesModel.photoF;



      generalProvider.setViewStoresModelAddEdit(AddEditMode, storeModel);
    });


  }



}



class TextTitleDescription extends StatelessWidget {
  final String? title;
  final String? description;

  const TextTitleDescription({Key? key,this.title,this.description}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          alignment: Alignment.centerRight,
          child:   Text(
            title!.toString(),
            textDirection: TextDirection.rtl,
            style: const TextStyle(
                color: Colors.black, fontWeight: FontWeight.bold, fontSize: 20),
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          alignment: Alignment.centerRight,
          child: Text(
            description!.toString(),
            textDirection: TextDirection.rtl,
            style: TextStyle(
                color: ColorsConstant.graniteGray,
                fontWeight: FontWeight.normal,
                fontSize: 20),
          ),
        )
      ],
    );
  }
}

class TextPointViewDescription extends StatelessWidget {
  final String? hint;
  final LatLng? tappedMarker;

  const TextPointViewDescription({Key? key,this.hint,this.tappedMarker}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          alignment: Alignment.centerRight,
          child:   Text(
            hint!.toString(),
            textDirection: TextDirection.rtl,
            style: const TextStyle(
                color: Colors.black, fontWeight: FontWeight.bold, fontSize: 14),
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          alignment: Alignment.centerRight,
          child: Text(
            'E => ${tappedMarker!.latitude.toString()}',
            textDirection: TextDirection.rtl,
            style: TextStyle(
                color: ColorsConstant.graniteGray,
                fontWeight: FontWeight.normal,
                fontSize: 12),
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          alignment: Alignment.centerRight,
          child: Text(
            'N => ${tappedMarker!.longitude.toString()}',
            textDirection: TextDirection.rtl,
            style: TextStyle(
                color: ColorsConstant.graniteGray,
                fontWeight: FontWeight.normal,
                fontSize: 12),
          ),
        ),

      ],
    );
  }
}




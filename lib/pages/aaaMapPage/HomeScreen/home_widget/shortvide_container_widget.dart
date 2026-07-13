import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:juhacar/FunServices/AddRLSFunServicesG.dart';
import 'package:juhacar/FunServices/CentralGetCOREWithTypeFilter.dart';
import 'package:juhacar/MyToFromServer/addQuery.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMediaTable.dart';
import 'package:juhacar/pages/aaaMapPage/MediaViewGeneral/Vertical_Viewer_Reels_General.dart';
import 'package:juhacar/pages/aaaMapPage/addpost/MediaOfCore/Vertical_Viewer_Reels.dart';
import 'package:juhacar/provider/GRefreshWidget_provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:juhacar/ramiwork/model/reel_video_model.dart';
import 'package:juhacar/ramiwork/screen/reels/reel_screen.dart';
import 'package:provider/provider.dart';

class ShortVideos extends StatefulWidget {
  final String DepartmentId;
  final String CategoryId;
  const ShortVideos(
      {Key? key, required this.DepartmentId, required this.CategoryId})
      : super(key: key);

  @override
  _ShortVideosState createState() => _ShortVideosState();
}

class _ShortVideosState
    extends State<ShortVideos> //with AutomaticKeepAliveClientMixin
{
  // @override
  // bool get wantKeepAlive => true;

  int haveReels = 0;
  @override
  void initState() {
    super.initState();
    MyUsersApp_Provider userProvider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);

    getDataShort(userProvider.userApp.token.toString());
  }

  @override
  void didUpdateWidget(covariant ShortVideos oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Check if DepartmentId or CategoryId has changed
    if (widget.DepartmentId != oldWidget.DepartmentId ||
        widget.CategoryId != oldWidget.CategoryId) {
      MyUsersApp_Provider userProvider =
          Provider.of<MyUsersApp_Provider>(context, listen: false);
      getDataShort(userProvider.userApp.token
          .toString()); // Fetch new data when props change
    }
  }

  Future<void> getDataShort(String token) async {
    GRefreshWidget_provider gRefreshWidget_providerProv =
        Provider.of<GRefreshWidget_provider>(context, listen: false);
    gRefreshWidget_providerProv.get_lReelsInCoreMainModel(
        token, 0, 30, widget.DepartmentId, widget.CategoryId);
  }

  @override
  Widget build(BuildContext context) {
    return const SizedBox.shrink();
  }

  Widget showNoData() {
    setState(() {
      haveReels = 2;
    });

    return Center(child: Text('No data available'));
  }
}

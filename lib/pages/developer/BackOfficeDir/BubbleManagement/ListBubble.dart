import 'package:flutter/material.dart';
import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/constants/utils.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/model/juhacarModels/BubbleItemModel.dart';
import 'package:juhacar/provider/GRefreshWidget_provider.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/provider/dataBaseProvider.dart';
import 'package:provider/provider.dart';

class ListBubbleItem extends StatefulWidget {
  const ListBubbleItem({super.key});

  @override
  State<ListBubbleItem> createState() => _ListBubbleItemState();
}

class _ListBubbleItemState extends State<ListBubbleItem> {
  int indexSelect = 0;
  late MyUsersApp_Provider userProvider;
  List<BubbleItemModel> lBubbleItemMode = [];
  String token = '';
  @override
  void initState() {
    super.initState();
    userProvider = Provider.of<MyUsersApp_Provider>(context, listen: false);
    token = userProvider.userApp.token.toString();
    getDataAllBubble(userProvider.userApp.token.toString(), 0, 20, []);
  }

  /// API for testing Bubble
  Future<void> getDataAllBubble(
      String token, int page, int limit, List<SearchDynModel>? textExpr) async {
    try {
      List<BubbleItemModel> lt = [];
      final mres = await dataBaseProvider()
          .getBubbleItemModelServiceFutureListDynNextPrev(
              '\"Index\" DESC ', page, limit, '', textExpr, token, []);

      List<BubbleItemModel>? lbubbleItemModeltmp = mres["lu"];
      if (lbubbleItemModeltmp!.length > 0) {
        lt = lbubbleItemModeltmp;

        lt.forEach((element) {
          element.AddEditMode = 2;
        });
        lBubbleItemMode = lt;
      } else {
        lBubbleItemMode = lt;
      }
    } catch (exp) {
      lBubbleItemMode = [];
    } finally {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height - 200,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              margin: const EdgeInsets.only(left: 14, right: 14, top: 10),
              height: 60,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      ElevatedButton(
                          onPressed: () async {
                            try {
                              final providerAddEditBufferProvider =
                                  Provider.of<GeneralProvider_provider>(context,
                                      listen: false);

                              BubbleItemModel bubbleItemModel =
                                  new BubbleItemModel.fromMapID(
                                      '', BubbleItemModel.staticToJsonID());
                              bubbleItemModel.Index =
                                  providerAddEditBufferProvider
                                      .Max_BubbleItemModel;
                              providerAddEditBufferProvider
                                  .setViewBubbleItemModelAddEdit(
                                      1, bubbleItemModel);
                              print('added');
                            } catch (exp) {
                              print(exp.toString());
                            }
                          },
                          child: Text('Add Bubble'))
                    ],
                  )
                ],
              ),
            ),
            Container(
              width: 600,
              height: 800,
              child: ListView.builder(
                scrollDirection: Axis.vertical, // Set horizontal scrolling
                itemCount: lBubbleItemMode
                    .length, // Replace with the actual number of items
                itemBuilder: (context, index) {
                  return ItemSliderAds(
                      indexRemove: indexRemove,
                      index: index,
                      filename: lBubbleItemMode[index]
                          .FullMedia!
                          .filename
                          .toString(), // Pass appropriate data
                      token: token, // Pass token if required
                      onRemove: () async {
                        await removeItem(
                            context, lBubbleItemMode[index], index);
                        // Define your close button action here, e.g., removing an ad from the carousel
                        print('onRemove button pressed!');
                      },
                      onEdit: () {
                        final providerAddEditBufferProvider =
                            Provider.of<GeneralProvider_provider>(context,
                                listen: false);

                        providerAddEditBufferProvider
                            .setViewBubbleItemModelAddEdit(
                                2, lBubbleItemMode[index]);
                        print('added');
                      });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  int indexRemove = -1;
  Future<void> removeItem(
      BuildContext context, BubbleItemModel bubbleItemModel, int index) async {
    try {
      indexRemove = index;
      setState(() {});
      MDbBasicInfoFun mDbBasicInfoFun = MDbBasicInfoFun();
      List<String> lImagePath = [];
      lBubbleItemMode.removeAt(index);
      if (bubbleItemModel.FullMedia != null &&
          bubbleItemModel.FullMedia!.filename.toString().isNotEmpty) {
        lImagePath.add(bubbleItemModel.FullMedia!.filename.toString());
      }

      bool IsRemove = await mDbBasicInfoFun.deleteDocFun(
          BubbleItemModel.staticNameCollection(),
          bubbleItemModel.id.toString(),
          token.toString(),
          lImagePath,
          context);

      if (IsRemove == true) {
        print('remove it');
      } else {
        showSnackBar(
          context,
          'Model select is empty',
        );
      }
    } catch (exp) {
      showSnackBar(
        context,
        '${exp.toString()}',
      );
    } finally {
      indexRemove = -1;
      setState(() {});
    }
  }

  Widget _buildPopupMenu(
      BuildContext context, BubbleItemModel bubbleItemModel, int dataIndex) {
    return PopupMenuButton<String>(
      padding: const EdgeInsets.all(0),
      icon: Icon(Icons.more_horiz),
      onSelected: (String value) {
        if (value == 'Edit') {
        } else if (value == 'Delete') {
          _showDeleteDialog(context, dataIndex);
        }
      },
      itemBuilder: (BuildContext context) {
        return [
          _buildPopupMenuItem('Edit', Icons.edit, 'تعديل'),
          _buildPopupMenuItem('Delete', Icons.remove, 'حذف'),
        ];
      },
    );
  }

  PopupMenuItem<String> _buildPopupMenuItem(
      String value, IconData icon, String text) {
    return PopupMenuItem(
      value: value,
      child: Row(
        children: [
          Icon(icon),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(text),
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, int dataIndex) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            title: Text('حذف المادة'),
            content: Text('هل انت متاكد من عملية الحذف؟'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text('تراجع'),
              ),
              TextButton(
                onPressed: () {
                  GRefreshWidget_provider gRefreshWidget_providerProv =
                      Provider.of<GRefreshWidget_provider>(context,
                          listen: false);
                  gRefreshWidget_providerProv.removeItem(
                      context, true, dataIndex);
                },
                child: Text('حذف', style: TextStyle(color: Colors.redAccent)),
              ),
            ],
          ),
        );
      },
    );
  }
}

class ItemSliderAds extends StatelessWidget {
  const ItemSliderAds(
      {Key? key,
      required this.indexRemove,
      required this.index,
      required this.filename,
      required this.token,
      required this.onRemove, // Add the onClose callback here
      required this.onEdit})
      : super(key: key);

  final int indexRemove;
  final int index;
  final String filename;
  final String token;
  final VoidCallback onRemove; // Define the callback function type
  final VoidCallback onEdit; // Define the callback function type

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.all(5),
          child: Container(
            width: 500,
            height: 800,
            decoration: BoxDecoration(
              // color: containerColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Image.network(
              '${firebaseUploadPublicUrl(filename.toString())}',
              loadingBuilder: (BuildContext context, Widget child,
                  ImageChunkEvent? loadingProgress) {
                if (loadingProgress == null) {
                  return child;
                }
                return Center(
                  child: CircularProgressIndicator(
                    value: loadingProgress.expectedTotalBytes != null
                        ? loadingProgress.cumulativeBytesLoaded /
                            loadingProgress.expectedTotalBytes!
                        : null,
                  ),
                );
              },
              fit: BoxFit.cover,
              errorBuilder: (context, exception, stackTrack) => Icon(
                Icons.error,
                size: 32,
              ),
              // height: 114,
              // height:(MediaQuery.of(context).size.height *0.55)/2.2,
              // width: double.infinity,
              // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
              headers: {
                'Content-Type': 'application/json; charset=UTF-8',
                'x-auth-token': token.toString(),
              },
            ),
          ),
        ),
        Positioned(
            top: 10,
            left: 10,
            child: index == indexRemove
                ? Container(
                    child: Image.asset(
                      'assets/loader.gif',
                      height: 20,
                      width: 50,
                    ),
                  )
                : GestureDetector(
                    onTap: onRemove,
                    child: Container(
                      color: Colors.redAccent,
                      child: Icon(Icons.close),
                    ))),
        Positioned(
            top: 10,
            right: 10,
            child: index == indexRemove
                ? Container(
                    child: Image.asset(
                      'assets/loader.gif',
                      height: 20,
                      width: 50,
                    ),
                  )
                : GestureDetector(
                    onTap: onEdit,
                    child: Container(
                      color: Colors.redAccent,
                      child: Icon(Icons.edit),
                    ))),
      ],
    );
  }
}

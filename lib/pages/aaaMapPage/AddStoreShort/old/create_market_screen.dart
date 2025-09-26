import 'package:flutter/material.dart';
import 'package:juhacar/constants/utils.dart';
import 'package:juhacar/model/juhacarModels/SettingCategoriesModel.dart';
import 'package:juhacar/model/juhacarModels/SettingDepartmentModel.dart';
import 'package:juhacar/model/juhacarModels/StoresModel.dart';
import 'package:juhacar/pages/aaaMapPage/search/widget/categroy_search_widget.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/GlobalKeyStatusForm_Provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:provider/provider.dart';
import 'package:emojis/emojis.dart'; // to use Emoji collection
// to use Emoji utilities

class CreateMarketScreen extends StatefulWidget {
  const CreateMarketScreen({Key? key}) : super(key: key);

  @override
  State<CreateMarketScreen> createState() => _CreateMarketScreenState();
}

class _CreateMarketScreenState extends State<CreateMarketScreen> {
  final TextEditingController _StoresTitle = TextEditingController();
  final TextEditingController _DepartmentSelected = TextEditingController();
  final TextEditingController _CategoriesSelected = TextEditingController();

  List<SettingDepartmentModel> ListDepartment = [];
  List<SettingCategoriesModel> ListCategories = [];

  List<SettingCategoriesModel> selectedData = [];
  List<SettingCategoriesModel> selectedDataTmp =
      []; //استخدمها لحفظ الاختيارات قبل الضغط على حفظ

  final GlobalKey<FormState> keyFS = GlobalKey<FormState>();
  late MyUsersApp_Provider myUsersApp_Provider;
  late GeneralProvider_provider generalProvider;
  late GSpecialLocalDataProvider gSpecialLocalDataProvider;
  late StoresModel storeModel =
      StoresModel.fromMap(StoresModel.staticToJsonID());
  late GlobalKeyStatusForm_Provider globalKeyStatusForm_Provider;
  // print(widget.keyFGK.currentState!.validate());
  int AddEditMode = 0;
  @override
  void initState() {
    super.initState();
    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    generalProvider =
        Provider.of<GeneralProvider_provider>(context, listen: false);
    globalKeyStatusForm_Provider =
        Provider.of<GlobalKeyStatusForm_Provider>(context, listen: false);
    gSpecialLocalDataProvider =
        Provider.of<GSpecialLocalDataProvider>(context, listen: false);

    ListDepartment =
        gSpecialLocalDataProvider.listSettingDepartmentModel.toList();
    ListCategories =
        gSpecialLocalDataProvider.ListSettingCategoriesModel.toList();

    storeModel = StoresModel.fromMap(generalProvider.storesModel.toJsonID());
    AddEditMode = generalProvider.viewStoresModelAddEdit;
    // AddEditMode = generalProvider.viewStoresModelAddEdit;
    if (AddEditMode == 1) {
      storeModel.UserId = myUsersApp_Provider.userApp.id.toString();
      storeModel.StoreGovernorate =
          myUsersApp_Provider.userApp.RegionCode.toString();

      // storeModel.StroeLogoImg =MetaDataModel.fromMap(myUsersApp_Provider.userApp.urlImageAvatar as Map<String,dynamic>) ;
      storeModel.StoreMob1WhatsApp =
          myUsersApp_Provider.userApp.MobileUser.toString();
      storeModel.DescriptionStore = 'اهلاً بك في المتجر الالكتروني';
      storeModel.StoreFacebookURL = 'https://juhacar.com';
      storeModel.StorewebsiteURL = 'https://juhacar.com';
      storeModel.InRecommendedStores = true;
    }
    _StoresTitle.text = storeModel.TitleStore.toString();
    if (storeModel.DepartmentActive.toString().isNotEmpty) {
      SettingDepartmentModel settingDepartmentModel = storeModel
          .ListDepartmentActive![0]; //SettingDepartmentModel.fromMap();
      ListCategories =
          gSpecialLocalDataProvider.ListSettingCategoriesModel.where(
              (Categorie) =>
                  Categorie.DepartmentId.toString().trim() ==
                  settingDepartmentModel.Department.toString()).toList();
      _DepartmentSelected.text = storeModel.DepartmentActive.toString();
    }
    if (storeModel.ListCategories!.length > 0) {
      storeModel.ListCategories!.forEach((element) {
        SettingCategoriesModel settingCategoriesModelTmp =
            new SettingCategoriesModel.fromMap(element.toJsonID());

        selectedData.add(settingCategoriesModelTmp);
      });

      String dataS = "";
      for (int i = 0; i < storeModel.ListCategories!.length; i++) {
        if (i == (storeModel.ListCategories!.length - 1))
          dataS +=
              '${Emojis.checkBoxWithCheck} ${storeModel.ListCategories![i].CategoriesAr}';
        else
          dataS +=
              "${Emojis.checkBoxWithCheck} ${storeModel.ListCategories![i].CategoriesAr} \n";
      }
      _CategoriesSelected.text = dataS;
    } else {
      selectedData = [];
      _CategoriesSelected.text = "";
    }

    checkStatus();
  }

  Future<void> checkStatus() async {
    Future.delayed(Duration(milliseconds: 500), () {
      if (_StoresTitle.text.isNotEmpty &&
          _DepartmentSelected.text.isNotEmpty &&
          _CategoriesSelected.text.isNotEmpty) {
        globalKeyStatusForm_Provider.setKeyFormStateGK(true);
      }
    });
  }

  @override
  void dispose() {
    _StoresTitle.dispose();
    _DepartmentSelected.dispose();
    _CategoriesSelected.dispose();
    print('dispose');
    super.dispose();
//
  }

  List<Widget> get BuildDepartmentWid {
    List<Widget> LWb = [];
    ListDepartment.forEach((element) {
      print(element.AssetsImg.toString());
      Widget Wb = GestureDetector(
        onTap: () {
          setState(() {
            _DepartmentSelected.text = element.DepartmentAr.toString();
            storeModel.DepartmentActive = _DepartmentSelected.text;
            storeModel.ListDepartmentActive = [];
            storeModel.ListDepartmentActive!.clear();
            storeModel.ListDepartmentActive!.add(element);
            ListCategories =
                gSpecialLocalDataProvider.ListSettingCategoriesModel.where(
                    (Categorie) =>
                        Categorie.DepartmentId.toString().trim() ==
                        element.Department.toString().trim()).toList();
            selectedData.clear();
            storeModel.ListCategories = [];
            _CategoriesSelected.text = '';
            Navigator.pop(context);
          });
        },
        child: MyDepartmentContainer(
            text: element.DepartmentAr.toString(),
            itsSelect: element.DepartmentAr.toString() ==
                _DepartmentSelected.text.toString(),
            icon: './assets/' + element.AssetsImg.toString()),
      );
      LWb.add(Wb);
    });
    return LWb;
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      onChanged: () {
        setState(() {
          print('from form ${keyFS.currentState!.validate()}');
          globalKeyStatusForm_Provider
              .setKeyFormStateGK(keyFS.currentState!.validate());
          if (AddEditMode == 1) {
            storeModel.photoF = generalProvider.storesModel.photoF;
          }

          storeModel.TitleStore = _StoresTitle.text;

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
          TextFiledContainer(
            maxLines: 1,
            controller: _StoresTitle,
            onTap: () {},
            title: "اسم المتجر",
            label: "ضع اسماً مناسب لمتجرك",
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: Divider(
              thickness: 1,
            ),
          ),
          TextFiledContainer(
            maxLines: 1,
            title: "اختيار القسم",
            isReadOnly: true,
            controller: _DepartmentSelected,
            label: "اختر القسم الذي يختص به متجرك",
            onTap: () {
              showModalBottomSheet(
                isDismissible: true,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20.0),
                ),
                context: context,
                builder: (context) {
                  return FractionallySizedBox(
                    heightFactor: 0.8,
                    child: Wrap(
                      alignment: WrapAlignment.center,
                      children: [
                        Container(
                          margin: const EdgeInsets.symmetric(vertical: 5),
                          width: 30,
                          height: 5,
                          decoration: BoxDecoration(
                              color: Colors.grey,
                              borderRadius: BorderRadius.circular(10)),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              width: MediaQuery.of(context).size.width * 0.10,
                            ),
                            const Text(
                              " ما القسم المعني به المتجر ؟",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                            IconButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                icon: const Icon(Icons.arrow_forward_rounded))
                          ],
                        ),
                        const Divider(
                          thickness: 1,
                        ),
                        const SizedBox(
                          height: 32,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: BuildDepartmentWid,
                        ),
                        Container(
                          height: MediaQuery.of(context).size.height * 0.4,
                        ),
                      ],
                    ),
                  );
                },
                isScrollControlled: true,
              );
            },
          ),
          TextFiledContainer(
              maxLines: (storeModel.ListCategories != null &&
                      storeModel.ListCategories!.length > 1)
                  ? storeModel.ListCategories!.length
                  : 1,
              title: "اختيار القسم الفرعي",
              isReadOnly: true,
              controller: _CategoriesSelected,
              label: "اختر القسم الفرعي الذي تختص به",
              onTap: () {
                //
                if (storeModel.ListCategories!.length > 0) {
                  selectedData.clear();

                  storeModel.ListCategories!.forEach((elementCategories) {
                    SettingCategoriesModel elementsettingCategoriesModelTmp =
                        new SettingCategoriesModel.fromMap(
                            elementCategories.toJsonID());

                    print(elementsettingCategoriesModelTmp);

                    selectedData.add(elementsettingCategoriesModelTmp);
                  });

                  print(storeModel.ListCategories!.length);
                } else {
                  selectedData.clear();
                }
                // setState(() {
                //
                // });
                if (storeModel.DepartmentActive.toString().isNotEmpty) {
                  showModalBottomSheet(
                    isDismissible: true,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                    context: context,
                    builder: (context2) {
                      return StatefulBuilder(
                        builder: (context, setState) {
                          return FractionallySizedBox(
                            heightFactor: 0.8,
                            child: Wrap(
                              alignment: WrapAlignment.center,
                              children: [
                                Container(
                                  margin:
                                      const EdgeInsets.symmetric(vertical: 5),
                                  width: 30,
                                  height: 5,
                                  decoration: BoxDecoration(
                                      color: Colors.grey,
                                      borderRadius: BorderRadius.circular(10)),
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        String data = "";
                                        if (selectedData.length > 0) {
                                          storeModel.ListCategories = [];
                                          selectedData.forEach((element) {
                                            storeModel.ListCategories!
                                                .add(element);
                                          });

                                          for (int i = 0;
                                              i <
                                                  storeModel
                                                      .ListCategories!.length;
                                              i++) {
                                            if (i ==
                                                (storeModel.ListCategories!
                                                        .length -
                                                    1))
                                              data +=
                                                  '${Emojis.checkBoxWithCheck} ${storeModel.ListCategories![i].CategoriesAr}';
                                            else
                                              data +=
                                                  "${Emojis.checkBoxWithCheck} ${storeModel.ListCategories![i].CategoriesAr} \n";
                                          }
                                        } else {
                                          storeModel.ListCategories = [];
                                        }

                                        setState(() {
                                          _CategoriesSelected.text = data;
                                        });
                                        Navigator.pop(context);
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.only(
                                            left: 30, right: 10),
                                        child: const Text(
                                          "حفظ",
                                          style: TextStyle(
                                              color: Colors.blue,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 18),
                                        ),
                                      ),
                                    ),
                                    const Text(
                                      "اختر القسم الفرعي",
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16),
                                    ),
                                    IconButton(
                                        onPressed: () {
                                          Navigator.pop(context);
                                        },
                                        icon: const Icon(
                                            Icons.arrow_forward_rounded))
                                  ],
                                ),
                                const Divider(
                                  thickness: 1,
                                ),
                                // const SearchASkWidget(),

                                Directionality(
                                  textDirection: TextDirection.rtl,
                                  child: SizedBox(
                                    height: 40,
                                    child: ListView.builder(
                                      shrinkWrap: false,
                                      scrollDirection: Axis.horizontal,
                                      padding: const EdgeInsets.only(top: 15),
                                      itemCount: selectedData.length,
                                      itemBuilder: (context, index) {
                                        return InkWell(
                                          onTap: () {
                                            setState(() {
                                              selectedData.removeAt(index);
                                            });
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 4),
                                            height: 30,
                                            alignment: Alignment.center,
                                            decoration: BoxDecoration(
                                                color: Colors.black,
                                                borderRadius:
                                                    BorderRadius.circular(8)),
                                            margin: const EdgeInsets.symmetric(
                                                horizontal: 8),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                Text(
                                                  '${selectedData[index].CategoriesAr}',
                                                  style: const TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 12,
                                                      fontWeight:
                                                          FontWeight.bold),
                                                ),
                                                const SizedBox(
                                                  width: 5,
                                                ),
                                                GestureDetector(
                                                  child: const Padding(
                                                    padding: EdgeInsets.only(
                                                        top: 2, left: 5),
                                                    child: Icon(
                                                      Icons.clear,
                                                      color: Colors.white,
                                                      size: 15,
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
                                const SizedBox(
                                  height: 60,
                                ),
                                SizedBox(
                                  height:
                                      MediaQuery.of(context).size.height * 0.56,
                                  child: ListView.builder(
                                    shrinkWrap: true,
                                    padding: const EdgeInsets.only(
                                        top: 0, left: 10, right: 10),
                                    itemCount: ListCategories.length,
                                    itemBuilder: (context, index) {
                                      return InkWell(
                                        onTap: () {
                                          print(
                                              ListCategories[index].Categories);
                                          bool FCategories = false;
                                          selectedData
                                              .forEach((selectedOnceData) {
                                            if (selectedOnceData.Categories
                                                    .toString() ==
                                                ListCategories[index]
                                                    .Categories) {
                                              FCategories = true;
                                            }
                                          });
                                          setState(() {
                                            if (FCategories == false) {
                                              selectedData
                                                  .add(ListCategories[index]);
                                            } else {
                                              selectedData.removeWhere(
                                                  (selectedOnceData) =>
                                                      selectedOnceData
                                                              .Categories
                                                          .toString() ==
                                                      ListCategories[index]
                                                          .Categories);
                                            }
                                            // if(!selectedData.contains(index)){
                                            //   selectedData.add(index);
                                            // }else{
                                            //   selectedData.remove(index);
                                            // }
                                          });
                                          // Navigator.pop(context);
                                        },
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.end,
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.end,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                Text(
                                                  ListCategories[index]
                                                      .CategoriesAr
                                                      .toString(),
                                                  style: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize: 16),
                                                ),
                                                Checkbox(
                                                    value: (selectedData
                                                            .where((elementSD) =>
                                                                elementSD.Categories
                                                                        .toString()
                                                                    .trim() ==
                                                                ListCategories[
                                                                        index]
                                                                    .Categories
                                                                    .toString()
                                                                    .trim())
                                                            .toList()
                                                            .length >
                                                        0),
                                                    onChanged: (v) {
                                                      // print(v);
                                                      // print('v');
                                                      // print(v);
                                                      // print(ListCategories[index].toJsonID());
                                                      // print(selectedData.first);

                                                      setState(() {
                                                        if (v == true) {
                                                          selectedData.add(
                                                              ListCategories[
                                                                  index]);
                                                        } else {
                                                          selectedData.remove(
                                                              ListCategories[
                                                                  index]);
                                                        }
                                                      });
                                                    }),
                                              ],
                                            ),
                                            const Padding(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 5),
                                              child: Divider(),
                                            )
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                Container(
                                  height:
                                      MediaQuery.of(context).size.height * 0.4,
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    },
                    isScrollControlled: true,
                  );
                } else {
                  showSnackBar(context, 'قم بتحديد القسم اولاً');
                }
              }),
        ],
      ),
    );
  }
}

class TextFiledContainer extends StatefulWidget {
  final String title;
  final String label;
  final int maxLines;
  final Function onTap;
  final TextEditingController? controller;
  final bool isReadOnly;
  const TextFiledContainer(
      {Key? key,
      this.title = "",
      this.label = "",
      required this.onTap,
      this.isReadOnly = false,
      this.controller,
      required this.maxLines})
      : super(key: key);

  @override
  State<TextFiledContainer> createState() => _TextFiledContainerState();
}

class _TextFiledContainerState extends State<TextFiledContainer> {
  bool isCheck = false;
  final FocusNode _focus = FocusNode();

  @override
  void initState() {
    super.initState();

    _focus.addListener(_onFocusChange);
  }

  @override
  void dispose() {
    super.dispose();
    _focus.removeListener(_onFocusChange);
    _focus.dispose();
  }

  void _onFocusChange() {
    setState(() {
      isCheck = _focus.hasFocus;
    });
    debugPrint("Focus: ${_focus.hasFocus.toString()}");
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Container(
          alignment: Alignment.bottomRight,
          margin: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(widget.title,
              textDirection: TextDirection.rtl,
              style: const TextStyle(
                  fontSize: 20,
                  color: Colors.black,
                  fontWeight: FontWeight.bold)),
        ),
        Container(
          height: 56 +
              ((widget.maxLines - 1) * 30) +
              (widget.maxLines > 1
                  ? (((1 / widget.maxLines - 1) * widget.maxLines - 1) + 30)
                  : 1),
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
              border: Border.all(
                  color: (isCheck)
                      ? ColorsConstant.blue
                      : ColorsConstant.graniteGray3,
                  width: 1.2),
              borderRadius: BorderRadius.circular(10)),
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: TextFormField(
              readOnly: widget.isReadOnly,
              focusNode: _focus,
              controller: widget.controller,
              onTap: () {
                widget.onTap();
              },
              maxLines: widget.maxLines,
              decoration: InputDecoration(
                focusColor: Colors.white,
                border: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(10.0),
                ),

                focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(10)),

                labelText: widget.label,

                //make hint text
                hintStyle: const TextStyle(
                  color: Colors.grey,
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ),
              validator: _validateTitleStore,
            ),
          ),
        ),
      ],
    );
  }

  String? _validateTitleStore(String? Name) {
    // Add the following line to set focus to the email field
    // if (Name!.isEmpty) _nameFocusNode.requestFocus();
    // 2
    if (Name!.isEmpty) {
      // final globalKeyStatusForm_Provider = Provider.of<GlobalKeyStatusForm_Provider>(context, listen: false);
      // print(widget.keyFGK.currentState!.validate());
      // globalKeyStatusForm_Provider.setGkeyFormState(widget.keyFGK);
      return 'املئ الحقل';
    } else {
      return null;
    }

    // 4
  }
}

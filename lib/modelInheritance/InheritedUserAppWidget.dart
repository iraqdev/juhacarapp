import 'package:flutter/material.dart';
import 'package:juhacar/model/userapp.dart';

class InheritedUserAppWidget extends InheritedWidget {
  final UserApp? userApp;

  InheritedUserAppWidget({required Widget child, this.userApp})
      : super(child: child);

  @override
  bool updateShouldNotify(InheritedUserAppWidget oldWidget) =>
      userApp != oldWidget.userApp;

  static UserApp? of(BuildContext context) => context
      .dependOnInheritedWidgetOfExactType<InheritedUserAppWidget>()!
      .userApp;
}

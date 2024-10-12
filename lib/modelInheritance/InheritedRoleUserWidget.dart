import 'package:flutter/material.dart';

class InheritedRoleUserWidget extends InheritedWidget {
  final String? RoleUser;


  InheritedRoleUserWidget({
    required Widget child,
    this.RoleUser
  }) : super(child: child);

  @override
  bool updateShouldNotify(InheritedRoleUserWidget oldWidget) => RoleUser != oldWidget.RoleUser;

  static String? of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<InheritedRoleUserWidget>()!.RoleUser;
}

//WidgetDropDown
import 'package:flutter/material.dart';
class SelModModel {
  String id;
  String name;
  @override
  String toString() {
    return '$id $name';
  }

  SelModModel(this.id, this.name);
}
class SelModModelWithWid {
  String id;
  String name;
 Widget widget;
  @override
  String toString() {
    return '$id $name';
  }

  SelModModelWithWid(this.id, this.name,this.widget);
}
class WidgetDropDown{
  final  targetOnModelList = [
    SelModModelWithWid('0', "selected",Text('selected', style: new TextStyle(color: Colors.white))),
    SelModModelWithWid('1', "Above target",Icon(Icons.arrow_upward,color: Colors.green,)),
    SelModModelWithWid('2', "On target",Icon(Icons.arrow_forward,color: Colors.yellowAccent,)),
    SelModModelWithWid('3', "Below target",Icon(Icons.arrow_downward,color: Colors.redAccent,)),
  ];


  final  riskModelList = [
    SelModModelWithWid('0', "selected",Text('selected', style: new TextStyle(color: Colors.white))),
    SelModModelWithWid('1', "High",Icon(Icons.circle,color: Colors.green,)),
    SelModModelWithWid('2', "Medium",Icon(Icons.circle,color: Colors.yellowAccent,)),
    SelModModelWithWid('3', "Low",Icon(Icons.circle,color: Colors.red,)),
  ];

  final  trendModelList = [
  SelModModelWithWid('0', "selected",Text('selected', style: new TextStyle(color: Colors.white))),
  SelModModelWithWid('1', "green",Icon(Icons.circle,color: Colors.green,)),
  SelModModelWithWid('2', "yellow",Icon(Icons.circle,color: Colors.yellowAccent,)),
  SelModModelWithWid('3', "red",Icon(Icons.circle,color: Colors.red,))
  ];


  final  DepartmentModelList = [
    SelModModelWithWid('0', "selected",Text('selected', style: new TextStyle(color: Colors.white))),
    SelModModelWithWid('1', "green",Icon(Icons.circle,color: Colors.green,)),
    SelModModelWithWid('2', "yellow",Icon(Icons.circle,color: Colors.yellowAccent,)),
    SelModModelWithWid('3', "red",Icon(Icons.circle,color: Colors.red,))
  ];



}
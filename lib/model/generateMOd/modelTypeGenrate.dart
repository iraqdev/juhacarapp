class TypeModel {
  String id;
  String name;
  @override
  String toString() {
    return '$id $name';
  }

  TypeModel(this.id, this.name);
}

//String,int,double,GeoPoint,DateTime,Date,bool,dynamic,List<dynamic>
final listTypeModel = [
  new TypeModel('select', 'select'),
  new TypeModel('String', 'String'),
  new TypeModel('int', 'int'),
  new TypeModel('bigint', 'bigint'),
  new TypeModel('double', 'double'),
  new TypeModel('GeoPoint', 'GeoPoint'),
  new TypeModel('DateTime', 'DateTime'),
  new TypeModel('Date', 'Date'),
  new TypeModel('bool', 'bool'),
  new TypeModel('dynamic', 'dynamic'), //for url attaches
  new TypeModel('List<dynamic>', 'List<dynamic>'), //for url attaches
];

final listTypeValidation = [
  new TypeModel('select', 'select'),
  new TypeModel('ShortPlainText', 'ShortPlainText'),
  new TypeModel('LongPlainText', 'LongPlainText'),
  new TypeModel('RichTextTool', 'RichTextTool'),
  new TypeModel('EmailTool', 'EmailTool'),
  new TypeModel('PasswordTool', 'PasswordTool'),
  new TypeModel('MobTool', 'MobTool'),
  new TypeModel('URLTool', 'URLTool'),
  new TypeModel('intNumberTool', 'intNumberTool'),
  new TypeModel('doubleNumberTool', 'doubleNumberTool'),
  new TypeModel('MoneyNumberTool', 'MoneyNumberTool'),
  new TypeModel('GeoPointTool', 'GeoPointTool'),
  new TypeModel('DateTool', 'DateTool'),
  new TypeModel('TimeTool', 'TimeTool'),
  new TypeModel('DateTimeTool', 'DateTimeTool'),
  new TypeModel('SwitchTool', 'SwitchTool'),
  new TypeModel('CheckBoxTool', 'CheckBoxTool'),
  new TypeModel('RadioBoxTool', 'RadioBoxTool'),
  new TypeModel('CompoBoxLocal', 'CompoBoxLocal'),
  new TypeModel('CompoBoxDBLocal', 'CompoBoxDBLocal'),
  new TypeModel('CompoBoxDataBase', 'CompoBoxDataBase'),
  new TypeModel('TypeAheadWithImage', 'TypeAheadWithImage'),
  new TypeModel('TypeAheadFromModel', 'TypeAheadFromModel'),
  new TypeModel('CheckBoxGroupTool', 'CheckBoxGroupTool'),
  new TypeModel('MultiChoiceTool', 'MultiChoiceTool'),
  new TypeModel('LinerScaleCheckBox', 'LinerScaleCheckBox'),
  new TypeModel('LinerScaleMultiChoice', 'LinerScaleMultiChoice'),
  new TypeModel('AttachesTool', 'AttachesTool'),
];
final listTypeSource = [
  new TypeModel('select', 'select'),
  new TypeModel('ServerDB', 'ServerDB'),
  new TypeModel('LocalDB', 'LocalDB')

];
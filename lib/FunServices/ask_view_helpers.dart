import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMediaTable.dart';

/// مسار صورة السؤال بأمان (بدون تعطل عند غياب الوسائط).
String safeAskImageFilename(CoreMainModel core) {
  final media = core.ListMedia;
  if (media == null || media.isEmpty) return '';
  for (final element in media) {
    if (element.ViewerType.toString() != 'Image') continue;
    final path = element.MediaPath?.filename?.toString().trim() ?? '';
    if (path.isNotEmpty) return path;
  }
  return '';
}

DateTime safeAskWidgetKeyTime(CoreMainModel core) {
  return core.DateUpdate ??
      core.DateCreated ??
      DateTime.fromMillisecondsSinceEpoch(0);
}

List<CoreMediaTable> safeAskMediaList(CoreMainModel core) {
  return core.ListMedia ?? const <CoreMediaTable>[];
}

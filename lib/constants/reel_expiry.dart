import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';

/// مدة بقاء الريلز ظاهراً في التطبيق ثم يُخفى ويُنظَّف من التخزين.
const Duration kReelVisibleDuration = Duration(hours: 24);

/// ريل تجاوز مدة العرض (يعتمد على [CoreMainModel.DateCreated]).
bool reelHasPassedTtl(CoreMainModel core) {
  if (core.JustReel != true) return false;
  final created = core.DateCreated;
  if (created == null) return false;
  return DateTime.now().difference(created) >= kReelVisibleDuration;
}

import 'package:juhacar/admin_dashboard/models/bulk_product_import.dart';
import 'package:juhacar/admin_dashboard/services/bulk_image_picker_stub.dart'
    if (dart.library.html) 'package:juhacar/admin_dashboard/services/bulk_image_picker_web.dart'
    if (dart.library.io) 'package:juhacar/admin_dashboard/services/bulk_image_picker_io.dart'
    as impl;

Future<List<BulkImportImageFile>> pickImagesFromDirectory() =>
    impl.pickImagesFromDirectory();

Future<List<BulkImportImageFile>> pickMultipleImageFiles() =>
    impl.pickMultipleImageFiles();

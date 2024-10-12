//MediaInfoModel

import 'dart:typed_data';

class MediaInfoModel {
  MediaInfoModel(
      [this.id,
      this.TitleMedia,
      this.LongTitleMedia,
      this.DiscrptionOfMove,
      this.rateMedia,
      this.DurationInMinute,
      this.ReleaseYear,
      this.Directors,
      this.Starring,
      this.Genres,
      this.ListQualityOfMove,
      this.ListAvailableTranslation,
      this.ListAvailableAudio,
      this.UrlOrginalMedia, //رابط الفلم
      this.UrlTrailer, //العرض التشويقي
      this.UrlThumbelLongitudinal, //  صورة تسويقية طولية الشكل
      this.UrlThumbelWide, //  صورة تسويقية عرضية الشكل
      this.UrlThumbellogoMedia, //  شعار الفلم
      this.ListUrlImageOfMarketingCampaign,
      this.FormatMedia,
      this.qualityMedia,
      this.sizeMedia,
      this.created,
      this.lastchangesession,
      this.idOrganization,
      this.NameOrganization,
      this.logoOrganization]);

  String? id;
  String? TitleMedia;
  String? LongTitleMedia;
  String? DiscrptionOfMove;

  int? rateMedia;
  int? DurationInMinute;
  int? ReleaseYear;

  String? Directors;
  String? Starring;
  String? Genres;

  String? UrlOrginalMedia; //رابط الفلم
  String? UrlTrailer; //العرض التشويقي
  String? UrlThumbelLongitudinal; //  صورة تسويقية طولية الشكل
  String? UrlThumbelWide; //  صورة تسويقية عرضية الشكل
  String? UrlThumbellogoMedia; //  شعار الفلم
  List<dynamic>? ListUrlImageOfMarketingCampaign;
  List<dynamic>? ListQualityOfMove;
  List<dynamic>? ListAvailableTranslation;
  List<dynamic>? ListAvailableAudio;

  String? FormatMedia;
  String? qualityMedia;
  int? sizeMedia;

  DateTime? created;
  DateTime? lastchangesession;

  String? idOrganization;
  String? NameOrganization;
  String? logoOrganization;

  Uint8List? datatoUpload;
  bool isBusyForDelete = false;

  String? AllFieldWantSearchToAdminOffice() {
    return this.NameOrganization.toString() +
        " " +
        this.idOrganization.toString() +
        " " +
        this.NameOrganization.toString() +
        " ";
  }

  static String staticNameCollection() {
    return 'MediaInfoModel';
  }

  static Map<String, dynamic> staticToJsonID() {
    return <String, dynamic>{
      'id': '',
      'TitleMedia': '',
      'LongTitleMedia': '',
      'DiscrptionOfMove': '',

      'rateMedia': 0,
      'DurationInMinute': 0,
      'ReleaseYear': 0,

      'Directors': '',
      'Starring': '',
      'Genres': '',

      'UrlOrginalMedia': '', //رابط الفلم
      'UrlTrailer': '', //العرض التشويقي
      'UrlThumbelLongitudinal': '', //  صورة تسويقية طولية الشكل
      'UrlThumbelWide': '', //  صورة تسويقية عرضية الشكل
      'UrlThumbellogoMedia': '', //  شعار الفلم
      'ListUrlImageOfMarketingCampaign': [],

      'ListQualityOfMove': [],
      'ListAvailableTranslation': [],
      'ListAvailableAudio': [],

      'FormatMedia': '',
      'qualityMedia': '',
      'sizeMedia': 0,
      'created':   DateTime.now().toIso8601String(),
      'lastchangesession':   DateTime.now().toIso8601String(),

      'idOrganization': '',
      'NameOrganization': '',
      'logoOrganization': ''
    };
  }

  Map<String, dynamic> toBasicInfoJson() => _itemToBasicInfoJson(this);
  Map<String, dynamic> _itemToBasicInfoJson(MediaInfoModel instance) {
    return <String, dynamic>{
      // 'id': instance.id??'',
      'TitleMedia': instance.TitleMedia ?? '',
      'LongTitleMedia': instance.LongTitleMedia ?? '',
      'ReleaseYear': instance.ReleaseYear ?? 0,
      'lastchangesession': instance.lastchangesession!=null ?   DateTime.now().toIso8601String():instance.lastchangesession!.toIso8601String(),
    };
  }

  Map<String, dynamic> toMoreInfoJson() => _itemToMoreInfoJson(this);
  Map<String, dynamic> _itemToMoreInfoJson(MediaInfoModel instance) {
    return <String, dynamic>{
      // 'id': instance.id??'',
      'DiscrptionOfMove': instance.DiscrptionOfMove ?? '',
      'rateMedia': instance.rateMedia ?? 0,
      'DurationInMinute': instance.DurationInMinute ?? 0,
      'Directors': instance.Directors ?? '',
      'Starring': instance.Starring ?? '',
      'Genres': instance.Genres ?? '',

      'lastchangesession': instance.lastchangesession!=null ?   DateTime.now().toIso8601String():instance.lastchangesession!.toIso8601String(),
    };
  }

  Map<String, dynamic> toJson() => _itemToJson(this);
  Map<String, dynamic> _itemToJson(MediaInfoModel instance) {
    return <String, dynamic>{
      // 'id': instance.id??'',
      'TitleMedia': instance.TitleMedia ?? '',
      'LongTitleMedia': instance.LongTitleMedia ?? '',
      'DiscrptionOfMove': instance.DiscrptionOfMove ?? '',

      'rateMedia': instance.rateMedia ?? 0,
      'DurationInMinute': instance.DurationInMinute ?? 0,
      'ReleaseYear': instance.ReleaseYear ?? 0,

      'Directors': instance.Directors ?? '',
      'Starring': instance.Starring ?? '',
      'Genres': instance.Genres ?? '',

      'UrlOrginalMedia': instance.UrlOrginalMedia ?? '', //رابط الفلم
      'UrlTrailer': instance.UrlTrailer ?? '', //العرض التشويقي
      'UrlThumbelLongitudinal':
          instance.UrlThumbelLongitudinal ?? '', //  صورة تسويقية طولية الشكل
      'UrlThumbelWide':
          instance.UrlThumbelWide ?? '', //  صورة تسويقية عرضية الشكل
      'UrlThumbellogoMedia': instance.UrlThumbellogoMedia ?? '', //  شعار الفلم
      'ListUrlImageOfMarketingCampaign':
          instance.ListUrlImageOfMarketingCampaign ?? [],

      'ListQualityOfMove': instance.ListQualityOfMove ?? [],
      'ListAvailableTranslation': instance.ListAvailableTranslation ?? [],
      'ListAvailableAudio': instance.ListAvailableAudio ?? [],

      'FormatMedia': instance.FormatMedia ?? '',
      'qualityMedia': instance.qualityMedia ?? '',
      'sizeMedia': instance.sizeMedia ?? 0, 
      'created': instance.created!=null ?   DateTime.now().toIso8601String():instance.created!.toIso8601String(),
      'lastchangesession': instance.lastchangesession!=null ?   DateTime.now().toIso8601String():instance.lastchangesession!.toIso8601String(),

      'idOrganization': instance.idOrganization ?? '',
      'NameOrganization': instance.NameOrganization ?? '',
      'logoOrganization': instance.logoOrganization ?? ''
    };
  }

  Map<String, dynamic> toJsonID() => _itemtoJsonID(this);
  Map<String, dynamic> _itemtoJsonID(MediaInfoModel instance) {
    return <String, dynamic>{
      'id': instance.id ?? '',
      'TitleMedia': instance.TitleMedia ?? '',
      'LongTitleMedia': instance.LongTitleMedia ?? '',
      'DiscrptionOfMove': instance.DiscrptionOfMove ?? '',

      'rateMedia': instance.rateMedia ?? 0,
      'DurationInMinute': instance.DurationInMinute ?? 0,
      'ReleaseYear': instance.ReleaseYear ?? 0,

      'Directors': instance.Directors ?? '',
      'Starring': instance.Starring ?? '',
      'Genres': instance.Genres ?? '',

      'UrlOrginalMedia': instance.UrlOrginalMedia ?? '', //رابط الفلم
      'UrlTrailer': instance.UrlTrailer ?? '', //العرض التشويقي
      'UrlThumbelLongitudinal':
          instance.UrlThumbelLongitudinal ?? '', //  صورة تسويقية طولية الشكل
      'UrlThumbelWide':
          instance.UrlThumbelWide ?? '', //  صورة تسويقية عرضية الشكل
      'UrlThumbellogoMedia': instance.UrlThumbellogoMedia ?? '', //  شعار الفلم
      'ListUrlImageOfMarketingCampaign':
          instance.ListUrlImageOfMarketingCampaign ?? [],
      'ListQualityOfMove': instance.ListQualityOfMove ?? [],
      'ListAvailableTranslation': instance.ListAvailableTranslation ?? [],
      'ListAvailableAudio': instance.ListAvailableAudio ?? [],

      'FormatMedia': instance.FormatMedia ?? '',
      'qualityMedia': instance.qualityMedia ?? '',
      'sizeMedia': instance.sizeMedia ?? 0,
      'created': instance.created!=null ?   DateTime.now().toIso8601String():instance.created!.toIso8601String(),
      'lastchangesession': instance.lastchangesession!=null ?   DateTime.now().toIso8601String():instance.lastchangesession!.toIso8601String(),

      'idOrganization': instance.idOrganization ?? '',
      'NameOrganization': instance.NameOrganization ?? '',
      'logoOrganization': instance.logoOrganization ?? ''
    };
  }

  MediaInfoModel.fromMap(Map<String, dynamic> mapData) {
    this.id = mapData['id'];
    this.TitleMedia = mapData['TitleMedia'] ?? '';
    this.LongTitleMedia = mapData['LongTitleMedia'] ?? '';
    this.DiscrptionOfMove = mapData['DiscrptionOfMove'] ?? '';

    this.rateMedia = mapData['rateMedia'] ?? 0;
    this.DurationInMinute = mapData['DurationInMinute'] ?? 0;
    this.ReleaseYear = mapData['ReleaseYear'] ?? 0;

    this.Directors = mapData['Directors'] ?? '';
    this.Starring = mapData['Starring'] ?? '';
    this.Genres = mapData['Genres'] ?? '';

    this.UrlOrginalMedia = mapData['UrlOrginalMedia'] ?? ''; //رابط الفلم
    this.UrlTrailer = mapData['UrlTrailer'] ?? ''; //العرض التشويقي
    this.UrlThumbelLongitudinal =
        mapData['UrlThumbelLongitudinal'] ?? ''; //  صورة تسويقية طولية الشكل
    this.UrlThumbelWide =
        mapData['UrlThumbelWide'] ?? ''; //  صورة تسويقية عرضية الشكل
    this.UrlThumbellogoMedia =
        mapData['UrlThumbellogoMedia'] ?? ''; //  شعار الفلم
    this.ListUrlImageOfMarketingCampaign =
        mapData['ListUrlImageOfMarketingCampaign'];
    this.ListQualityOfMove = mapData['ListQualityOfMove'];
    this.ListAvailableTranslation = mapData['ListAvailableTranslation'];
    this.ListAvailableAudio = mapData['ListAvailableAudio'];

    this.FormatMedia = mapData['FormatMedia'] ?? '';
    this.qualityMedia = mapData['qualityMedia'] ?? '';
    this.sizeMedia = mapData['sizeMedia'] ?? 0;
    this.created = mapData['created'] == null
        ? null
        : DateTime.parse(mapData['created']
            ); // mapData['timeBeginTrip']);
    this.lastchangesession = mapData['lastchangesession'] == null
        ? null
        : DateTime.parse(
            mapData['lastchangesession']);

    this.idOrganization = mapData['idOrganization'] ?? '';
    this.NameOrganization = mapData['NameOrganization'] ?? '';
    this.logoOrganization = mapData['logoOrganization'] ?? '';
  }
  MediaInfoModel.fromMapID(String? did, Map<String, dynamic> mapData) {
    this.id = did;
    this.TitleMedia = mapData['TitleMedia'] ?? '';
    this.LongTitleMedia = mapData['LongTitleMedia'] ?? '';
    this.DiscrptionOfMove = mapData['DiscrptionOfMove'] ?? '';

    this.rateMedia = mapData['rateMedia'] ?? 0;
    this.DurationInMinute = mapData['DurationInMinute'] ?? 0;
    this.ReleaseYear = mapData['ReleaseYear'] ?? 0;

    this.Directors = mapData['Directors'] ?? '';
    this.Starring = mapData['Starring'] ?? '';
    this.Genres = mapData['Genres'] ?? '';

    this.UrlOrginalMedia = mapData['UrlOrginalMedia'] ?? ''; //رابط الفلم
    this.UrlTrailer = mapData['UrlTrailer'] ?? ''; //العرض التشويقي
    this.UrlThumbelLongitudinal =
        mapData['UrlThumbelLongitudinal'] ?? ''; //  صورة تسويقية طولية الشكل
    this.UrlThumbelWide =
        mapData['UrlThumbelWide'] ?? ''; //  صورة تسويقية عرضية الشكل
    this.UrlThumbellogoMedia =
        mapData['UrlThumbellogoMedia'] ?? ''; //  شعار الفلم

    this.ListUrlImageOfMarketingCampaign =
        mapData['ListUrlImageOfMarketingCampaign'];
    this.ListQualityOfMove = mapData['ListQualityOfMove'];
    this.ListAvailableTranslation = mapData['ListAvailableTranslation'];
    this.ListAvailableAudio = mapData['ListAvailableAudio'];

    this.FormatMedia = mapData['FormatMedia'] ?? '';
    this.qualityMedia = mapData['qualityMedia'] ?? '';
    this.sizeMedia = mapData['sizeMedia'] ?? 0;
    //this.timeBeginTrip= mapData['timeBeginTrip'] == null ? null : DateTime.parse(mapData['timeBeginTrip']);// mapData['timeBeginTrip']);
    this.created = mapData['created'] == null
        ? null
        : DateTime.parse(mapData['created']
            ); // mapData['timeBeginTrip']);
    this.lastchangesession = mapData['lastchangesession'] == null
        ? null
        : DateTime.parse(
            mapData['lastchangesession']);

    this.idOrganization = mapData['idOrganization'] ?? '';
    this.NameOrganization = mapData['NameOrganization'] ?? '';
    this.logoOrganization = mapData['logoOrganization'] ?? '';
  }
}

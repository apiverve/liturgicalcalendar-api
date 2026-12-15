/// Response models for the Liturgical Calendar API.

/// API Response wrapper.
class LiturgicalcalendarResponse {
  final String status;
  final dynamic error;
  final LiturgicalcalendarData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  LiturgicalcalendarResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory LiturgicalcalendarResponse.fromJson(Map<String, dynamic> json) => LiturgicalcalendarResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? LiturgicalcalendarData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Liturgical Calendar API.

class LiturgicalcalendarData {
  Map<String, List<LiturgicalcalendarDataItem>> entries;

  LiturgicalcalendarData(this.entries);

  factory LiturgicalcalendarData.fromJson(dynamic json) => LiturgicalcalendarData((json as Map).map((k0, e0) => MapEntry(k0 as String, (e0 as List).map((e1) => LiturgicalcalendarDataItem.fromJson(e1 as Map<String, dynamic>)).toList())));
}

class LiturgicalcalendarDataItem {
  String? id;
  String? name;
  String? precedence;
  String? rank;
  bool? isHolyDayOfObligation;
  bool? isOptional;
  List<String>? colors;

  LiturgicalcalendarDataItem({
    this.id,
    this.name,
    this.precedence,
    this.rank,
    this.isHolyDayOfObligation,
    this.isOptional,
    this.colors,
  });

  factory LiturgicalcalendarDataItem.fromJson(Map<String, dynamic> json) => LiturgicalcalendarDataItem(
      id: json['id'],
      name: json['name'],
      precedence: json['precedence'],
      rank: json['rank'],
      isHolyDayOfObligation: json['isHolyDayOfObligation'],
      isOptional: json['isOptional'],
      colors: (json['colors'] as List?)?.cast<String>(),
    );
}

class LiturgicalcalendarRequest {
  int? month;
  int? year;

  LiturgicalcalendarRequest({
    this.month,
    this.year,
  });

  Map<String, dynamic> toJson() => {
      if (month != null) 'month': month,
      if (year != null) 'year': year,
    };
}

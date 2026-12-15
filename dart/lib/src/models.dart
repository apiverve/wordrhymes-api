/// Response models for the Rhyming Words API.

/// API Response wrapper.
class WordrhymesResponse {
  final String status;
  final dynamic error;
  final WordrhymesData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  WordrhymesResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory WordrhymesResponse.fromJson(Map<String, dynamic> json) => WordrhymesResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? WordrhymesData.fromJson(json['data']) : null,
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

/// Response data for the Rhyming Words API.

class WordrhymesData {
  String? word;
  num? rhymeCount;
  num? totalRhymes;
  List<String>? rhymes;

  WordrhymesData({
    this.word,
    this.rhymeCount,
    this.totalRhymes,
    this.rhymes,
  });

  factory WordrhymesData.fromJson(Map<String, dynamic> json) => WordrhymesData(
      word: json['word'],
      rhymeCount: json['rhymeCount'],
      totalRhymes: json['totalRhymes'],
      rhymes: (json['rhymes'] as List?)?.cast<String>(),
    );
}

class WordrhymesRequest {
  String word;
  int? limit;

  WordrhymesRequest({
    required this.word,
    this.limit,
  });

  Map<String, dynamic> toJson() => {
      'word': word,
      if (limit != null) 'limit': limit,
    };
}

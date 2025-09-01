import 'package:flutter_api/data/model/tourism.dart';

class ToursimListResponse {
  final bool error;
  final String message;
  final int count;
  final List<Tourism> places;

  ToursimListResponse({
    required this.error,
    required this.message,
    required this.count,
    required this.places,
  });

  factory ToursimListResponse.fromJson(Map<String, dynamic> json) {
    return ToursimListResponse(
      error: json["error"],
      message: json["message"],
      count: json["count"],
      places: json["places"] != null
          ? List<Tourism>.from(json["places"]!.map((x) => Tourism.fromJson(x)))
          : <Tourism>[],
    );
  }
}

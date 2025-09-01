import 'dart:convert';

import 'package:flutter_api/data/model/toursim_detail_response.dart';
import 'package:flutter_api/data/model/toursim_list_response.dart';
import 'package:http/http.dart' as http;

class ApiService {
  static const String _baseUrl = "https://tourism-api.dicoding.dev";

  Future<ToursimListResponse> getTourismList() async {
    final response = await http.get(Uri.parse("$_baseUrl/list"));

    if (response.statusCode == 200) {
      return ToursimListResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load toursim list');
    }
  }

  Future<TourismDetailResponse> getTourismDetail(int id) async {
    final response = await http.get(Uri.parse("$_baseUrl/detail/$id"));

    if (response.statusCode == 200) {
      return TourismDetailResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load tourism detail');
    }
  }
}

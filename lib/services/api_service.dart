import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/restaurant.dart';
import '../models/restaurant_detail.dart';

class ApiService {
  final String base = "https://restaurant-api.dicoding.dev";

  
  Future<List<Restaurant>> fetchRestaurants() async {
    final res = await http.get(Uri.parse("$base/list"));

    if (res.statusCode == 200) {
      List data = jsonDecode(res.body)["restaurants"];
      return data.map((e) => Restaurant.fromJson(e)).toList();
    }
    throw Exception("Failed to load restaurants");
  }

  
  Future<RestaurantDetail> fetchRestaurantDetail(String id) async {
    final res = await http.get(Uri.parse("$base/detail/$id"));

    if (res.statusCode == 200) {
      return RestaurantDetail.fromJson(jsonDecode(res.body));
    }
    throw Exception("Failed to load detail");
  }

  
  Future<List<Restaurant>> searchRestaurant(String q) async {
    final res = await http.get(Uri.parse("$base/search?q=$q"));

    if (res.statusCode == 200) {
      List data = jsonDecode(res.body)["restaurants"];
      return data.map((e) => Restaurant.fromJson(e)).toList();
    }
    throw Exception("Failed to search restaurant");
  }
}

class RestaurantDetail {
  final String id;
  final String name;
  final String description;
  final String pictureId;
  final String city;
  final String address;
  final double rating;

  final List<String> categories;
  final List<String> foods;
  final List<String> drinks;

  final List<CustomerReview> reviews;

  RestaurantDetail({
    required this.id,
    required this.name,
    required this.description,
    required this.pictureId,
    required this.city,
    required this.address,
    required this.rating,
    required this.categories,
    required this.foods,
    required this.drinks,
    required this.reviews,
  });

  factory RestaurantDetail.fromJson(Map<String, dynamic> json) {
    final restaurant = json["restaurant"];

    return RestaurantDetail(
      id: restaurant["id"],
      name: restaurant["name"],
      description: restaurant["description"],
      pictureId: restaurant["pictureId"],
      city: restaurant["city"],
      address: restaurant["address"],
      rating: restaurant["rating"].toDouble(),
      categories: (restaurant["categories"] as List)
          .map((e) => e["name"].toString())
          .toList(),
      foods: (restaurant["menus"]["foods"] as List)
          .map((e) => e["name"].toString())
          .toList(),
      drinks: (restaurant["menus"]["drinks"] as List)
          .map((e) => e["name"].toString())
          .toList(),
      reviews: (restaurant["customerReviews"] as List)
          .map((e) => CustomerReview.fromJson(e))
          .toList(),
    );
  }
}

class CustomerReview {
  final String name;
  final String review;
  final String date;

  CustomerReview({
    required this.name,
    required this.review,
    required this.date,
  });

  factory CustomerReview.fromJson(Map<String, dynamic> json) {
    return CustomerReview(
      name: json["name"],
      review: json["review"],
      date: json["date"],
    );
  }
}

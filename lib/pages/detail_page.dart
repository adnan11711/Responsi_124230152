import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/restaurant_detail.dart';
import '../services/favorite_service.dart';
import '../models/favorite_item.dart';

class DetailPage extends StatefulWidget {
  final String id;
  final String title;

  const DetailPage({super.key, required this.id, required this.title});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  bool isFavorite = false;

  @override
  void initState() {
    super.initState();
    _checkFavorite();
  }

  Future<void> _checkFavorite() async {
    final favs = await FavoriteService.getFavorites();
    setState(() {
      isFavorite = favs.any((item) => item.id.toString() == widget.id);
    });
  }

  Future<void> _toggleFavorite(RestaurantDetail data) async {
    if (isFavorite) {
      final list = await FavoriteService.getFavorites();
      final index = list.indexWhere((item) => item.id.toString() == widget.id);

      if (index != -1) {
        await FavoriteService.removeAt(index);
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("${data.name} dihapus dari Favorite")),
      );
    } else {
      final fav = FavoriteItem(
        id: int.tryParse(data.id) ?? 0,
        title: data.name,
        imageUrl:
            "https://restaurant-api.dicoding.dev/images/small/${data.pictureId}",
        menu: "restaurants",
      );

      await FavoriteService.addFavorite(fav);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("${data.name} ditambahkan ke Favorite")),
      );
    }

    setState(() => isFavorite = !isFavorite);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffe7f3ff),

      appBar: AppBar(
        title: const Text("Detail"),
        backgroundColor: Colors.blue,
        centerTitle: true,
        elevation: 0,

        actions: [
          FutureBuilder(
            future: ApiService().fetchRestaurantDetail(widget.id),
            builder: (_, snapshot) {
              if (!snapshot.hasData) return const SizedBox();

              final data = snapshot.data as RestaurantDetail;

              return IconButton(
                icon: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: isFavorite ? Colors.red : Colors.white,
                ),
                onPressed: () => _toggleFavorite(data),
              );
            },
          ),
        ],
      ),

      body: FutureBuilder(
        future: ApiService().fetchRestaurantDetail(widget.id),
        builder: (_, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          RestaurantDetail data = snapshot.data!;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          "https://restaurant-api.dicoding.dev/images/large/${data.pictureId}",
                        ),
                      ),

                      const SizedBox(height: 15),

                      Text(
                        data.name,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue.shade900,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        "📍 ${data.city} — ${data.address}",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade700,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        "⭐ ${data.rating}",
                        style: const TextStyle(
                          fontSize: 15,
                          color: Colors.orange,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 16),

                      const Text(
                        "Description",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        data.description,
                        style: const TextStyle(height: 1.5),
                      ),

                      const SizedBox(height: 16),

                      const Text(
                        "Categories",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      for (var c in data.categories) Text("• $c"),

                      const SizedBox(height: 16),

                      const Text(
                        "Foods",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      for (var f in data.foods) Text("🍽 $f"),

                      const SizedBox(height: 16),

                      const Text(
                        "Drinks",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      for (var d in data.drinks) Text("🥤 $d"),

                      const SizedBox(height: 16),

                      const Text(
                        "Customer Reviews",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      for (var r in data.reviews)
                        ListTile(
                          title: Text(r.name),
                          subtitle: Text(r.review),
                          trailing: Text(r.date),
                        ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),
              ],
            ),
          );
        },
      ),
    );
  }
}

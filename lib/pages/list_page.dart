import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/restaurant.dart';
import 'detail_page.dart';

class ListPage extends StatelessWidget {
  final String menu;
  final String title;

  const ListPage({super.key, required this.menu, required this.title});

  @override
  Widget build(BuildContext context) {
    final api = ApiService();

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: FutureBuilder(
        future: api.fetchRestaurants(),
        builder: (_, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          List<Restaurant> data = snapshot.data!;

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: data.length,
            itemBuilder: (_, i) {
              Restaurant r = data[i];

              return Container(
                margin: const EdgeInsets.only(bottom: 15),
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
                child: ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      "https://restaurant-api.dicoding.dev/images/small/${r.pictureId}",
                      width: 90,
                      fit: BoxFit.cover,
                    ),
                  ),
                  title: Text(
                    r.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue.shade900,
                    ),
                  ),
                  subtitle: Text("📍 ${r.city} • ⭐ ${r.rating}"),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailPage(id: r.id, title: r.name),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:random_quote/controller.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});
  @override
  Widget build(BuildContext context) {
    final controller = Get.find<Controller>();
    return Scaffold(
      appBar: AppBar(title: Text('Favorites Page'), centerTitle: true),
      body: Padding(
        padding: EdgeInsetsGeometry.fromLTRB(20, 10, 20, 10),
        child: Obx(() {
          final list = controller.favoritesQuotes.value;

          if (list == null || list.isEmpty) {
            return Center(child: Text('There is no Favorites yet.'));
          }
          return ListView.builder(
            itemCount: list.length,
            itemBuilder: (context, index) {
              final q = list[index];
              return Card(
                child: ListTile(title: Text(q.quote), subtitle: Text(q.author)),
              );
            },
          );
        }),
      ),
    );
  }
}

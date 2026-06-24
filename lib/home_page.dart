import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:random_quote/favorites_page.dart';

import 'controller.dart'; // Adjust this import path to match your project structure

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Find and inject your Controller instance
    final Controller controller = Get.put(Controller());

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.to(FavoritesPage());
          },
          icon: Icon(Icons.favorite),
        ),
        title: const Text('Random Quotes'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Spacer to balance the top area
              const Spacer(),

              // 2. Wrap the text display in Obx to listen for updates automatically
              Obx(() {
                final currentQuote = controller.quote.value;

                // Handle the initial state when no quote is loaded yet
                if (currentQuote == null) {
                  return const Text(
                    'Press the button below to get a quote!',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  );
                }

                // Display the current quote and author safely
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '"${currentQuote.quote}"',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      '- ${currentQuote.author}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.blueGrey,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                );
              }),

              const Spacer(),

              // 3. The "New Quote" button anchored to the bottom
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => controller.getRandomQuote(),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'New Quote',
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () =>
                        controller.addFavorites(controller.quote.value!.id),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Icon(Icons.favorite),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

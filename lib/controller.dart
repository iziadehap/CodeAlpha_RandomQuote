// import 'dart:nativewrappers/_internal/vm/lib/math_patch.dart';

import 'dart:math';

import 'package:get/get.dart';
import 'package:hive_ce/hive.dart';
import 'package:random_quote/data.dart';
import 'package:random_quote/model.dart';

class Controller extends GetxController {
  final _hiveBoxKey = 'hive_box';
  final _favoritesKey = 'favorites';

  late Box box;

  final quote = Rxn<Quotes>();
  final favoritesQuotes = Rxn<List<Quotes>>();

  @override
  void onInit() async {
    super.onInit();
    box = await Hive.openBox(_hiveBoxKey);
    getFavoritesQuotes();
  }

  void getRandomQuote() {
    quote.value = localQuotes[Random().nextInt(localQuotes.length)];
  }

  void getFavoritesQuotes() {
    final ids = getFavoritesIds();
    final List<Quotes> FQ = localQuotes
        .where((q) => ids.contains(q.id))
        .toList();
    favoritesQuotes.value = FQ;
  }

  Future<void> addFavorites(int id) async {
    var data = getFavoritesIds();
    data.add(id);

    box.put(_favoritesKey, data);
    getFavoritesQuotes();
  }

  List<int> getFavoritesIds() {
    var data = box.get(_favoritesKey);
    if (data == null) return [];

    return List<int>.from(data);
  }

  Quotes getQuoteFromId(int id) {
    return localQuotes.firstWhere((quote) => quote.id == id);
  }
}

import 'package:flutter/foundation.dart';
import '../models/product.dart';

class FavoritesService extends ChangeNotifier {
  FavoritesService._();
  static final FavoritesService instance = FavoritesService._();

  final Set<int> _ids = {};

  bool isFavorite(Product product) => _ids.contains(product.id);

  void toggle(Product product) {
    if (!_ids.remove(product.id)) _ids.add(product.id);
    notifyListeners();
  }
}

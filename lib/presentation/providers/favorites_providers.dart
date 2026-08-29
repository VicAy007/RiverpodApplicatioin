import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core_providers.dart';
import 'product_providers.dart';

const _kFavoritesKey = 'favorite_product_ids';

/// Notifier gérant l'ensemble des ids de produits favoris.
/// Toute modification est immédiatement persistée dans SharedPreferences,
/// ce qui garantit que les favoris survivent à la fermeture de l'app.
class FavoritesNotifier extends StateNotifier<Set<String>> {
  final Ref ref;

  FavoritesNotifier(this.ref) : super(<String>{}) {
    _loadFromDisk();
  }

  Future<void> _loadFromDisk() async {
    final prefs = await ref.read(sharedPreferencesProvider.future);
    final stored = prefs.getStringList(_kFavoritesKey) ?? <String>[];
    state = stored.toSet();
  }

  Future<void> _persist() async {
    final prefs = await ref.read(sharedPreferencesProvider.future);
    await prefs.setStringList(_kFavoritesKey, state.toList());
  }

  bool isFavorite(String productId) => state.contains(productId);

  Future<void> toggle(String productId) async {
    if (state.contains(productId)) {
      state = {...state}..remove(productId);
    } else {
      state = {...state, productId};
    }
    await _persist();
  }

  Future<void> remove(String productId) async {
    if (!state.contains(productId)) return;
    state = {...state}..remove(productId);
    await _persist();
  }
}

/// PROVIDER 12 — favoritesProvider
/// Type   : StateNotifierProvider<FavoritesNotifier, Set<String>>
/// Rôle   : gère l'ajout/suppression des favoris ET leur persistance locale
///          via SharedPreferences (SharedPreferences alimenté par le
///          PROVIDER 1). C'est le seul endroit où la logique de
///          persistance des favoris est écrite.
/// Usage  : lu depuis le Catalogue et le Détail produit (icône cœur),
///          lu depuis l'écran Favoris pour l'affichage de la liste.
final favoritesProvider = StateNotifierProvider<FavoritesNotifier, Set<String>>((ref) {
  return FavoritesNotifier(ref);
});

/// PROVIDER 13 — favoriteProductsProvider
/// Type   : Provider<AsyncValue<List<Product>>>
/// Rôle   : croise les ids favoris avec la liste des produits chargés pour
///          fournir directement les objets Product favoris à l'écran Favoris.
final favoriteProductsProvider = Provider((ref) {
  final favoriteIds = ref.watch(favoritesProvider);
  final asyncProducts = ref.watch(productsProvider);
  return asyncProducts.whenData(
    (products) => products.where((p) => favoriteIds.contains(p.id)).toList(),
  );
});

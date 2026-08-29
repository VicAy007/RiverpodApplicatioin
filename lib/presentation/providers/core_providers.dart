import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/datasources/product_local_datasource.dart';
import '../../data/repositories/product_repository_impl.dart';
import '../../domain/repositories/product_repository.dart';

/// PROVIDER 1 — sharedPreferencesProvider
/// Type   : FutureProvider<SharedPreferences>
/// Rôle   : expose une instance unique de SharedPreferences, nécessaire
///          à la persistance locale des favoris.
/// Usage  : lu par [FavoritesNotifier] pour lire/écrire les favoris sur disque.
final sharedPreferencesProvider = FutureProvider<SharedPreferences>((ref) {
  return SharedPreferences.getInstance();
});

/// PROVIDER 2 — productLocalDataSourceProvider
/// Type   : Provider<ProductLocalDataSource>
/// Rôle   : fournit la source de données brute (fake API / JSON local).
/// Usage  : injectée dans le repository ci-dessous.
final productLocalDataSourceProvider = Provider<ProductLocalDataSource>((ref) {
  return ProductLocalDataSource();
});

/// PROVIDER 3 — productRepositoryProvider
/// Type   : Provider<ProductRepository>
/// Rôle   : expose l'abstraction du repository à toute la couche présentation,
///          qui ne connaît donc jamais l'implémentation concrète ni la source
///          de données brute.
/// Usage  : consommé par [productsProvider].
final productRepositoryProvider = Provider<ProductRepository>((ref) {
  final dataSource = ref.watch(productLocalDataSourceProvider);
  return ProductRepositoryImpl(dataSource: dataSource);
});

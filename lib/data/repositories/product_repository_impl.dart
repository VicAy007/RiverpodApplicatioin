import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_local_datasource.dart';

/// Implémentation concrète du contrat [ProductRepository].
/// C'est le SEUL point de passage entre la couche data et la couche domaine.
class ProductRepositoryImpl implements ProductRepository {
  final ProductLocalDataSource dataSource;

  ProductRepositoryImpl({required this.dataSource});

  @override
  Future<List<Product>> fetchProducts() async {
    // On pourrait ici gérer des erreurs réseau, du cache, etc.
    return dataSource.getProducts();
  }
}

/// Entité métier représentant un produit (sneaker).
/// Ne contient aucune logique d'UI ni de persistance : c'est un modèle pur.
class Product {
  final String id;
  final String name;
  final String brand;
  final String description;
  final double price;
  final String imageUrl;
  final String category; // ex: "Running", "Lifestyle", "Basketball"
  final double rating;
  final bool inStock;

  const Product({
    required this.id,
    required this.name,
    required this.brand,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.category,
    required this.rating,
    required this.inStock,
  });
}

/// Data model — same role as the DTOs under lib/model/ in Sales KPI.
class Product {
  final String id;
  final String name;
  final String category;
  final String brand;
  final String description;

  /// Current selling price in BDT.
  final double price;

  /// Price before discount; 0 means "no discount".
  final double oldPrice;

  final double rating;

  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.brand,
    required this.description,
    required this.price,
    this.oldPrice = 0,
    this.rating = 4.5,
  });

  bool get hasDiscount => oldPrice > price;

  int get discountPercent =>
      hasDiscount ? (((oldPrice - price) / oldPrice) * 100).round() : 0;

  /// Demo product image (seeded so every product always shows the same photo).
  String get imageUrl => 'https://picsum.photos/seed/shopdemo-$id/600/600';
}

import '../model/product.dart';
import 'demo_products.dart';

/// Repository layer — the same seam Sales KPI uses between logic
/// classes and data sources. Swap [DemoProducts] for API calls later
/// and no screen changes.
class ProductRepository {
  List<Product> getAll() => DemoProducts.all;

  List<String> getCategories() {
    final seen = <String>{};
    for (final p in DemoProducts.all) {
      seen.add(p.category);
    }
    return ['All', ...seen];
  }

  List<Product> byCategory(String category) => category == 'All'
      ? DemoProducts.all
      : DemoProducts.all.where((p) => p.category == category).toList();

  List<Product> search(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return DemoProducts.all;
    return DemoProducts.all
        .where((p) =>
            p.name.toLowerCase().contains(q) ||
            p.category.toLowerCase().contains(q) ||
            p.brand.toLowerCase().contains(q))
        .toList();
  }

  List<Product> filter({String category = 'All', String query = ''}) {
    var list = byCategory(category);
    final q = query.trim().toLowerCase();
    if (q.isNotEmpty) {
      list = list
          .where((p) =>
              p.name.toLowerCase().contains(q) ||
              p.brand.toLowerCase().contains(q))
          .toList();
    }
    return list;
  }

  Product? byId(String id) {
    for (final p in DemoProducts.all) {
      if (p.id == id) return p;
    }
    return null;
  }
}

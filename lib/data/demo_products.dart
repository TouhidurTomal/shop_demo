import '../model/product.dart';

/// 32 demo products across 5 categories. In a real app this comes from
/// the backend; here it is local so the demo runs with no server.
abstract class DemoProducts {
  static const List<Product> all = [
    // ------------------------------------------------------------------ Electronics
    Product(id: 'e01', name: 'Wireless Earbuds Pro', category: 'Electronics', brand: 'TechPro', price: 3499, oldPrice: 4999, rating: 4.7, description: 'Bluetooth 5.3 earbuds with active noise cancellation, 30-hour case battery and IPX5 water resistance.'),
    Product(id: 'e02', name: 'Smart Watch Series 7', category: 'Electronics', brand: 'TechPro', price: 8999, oldPrice: 11999, rating: 4.6, description: 'AMOLED display, heart-rate and SpO2 tracking, 14-day battery, 120+ sport modes.'),
    Product(id: 'e03', name: 'Boom Bluetooth Speaker', category: 'Electronics', brand: 'SoundWave', price: 2799, rating: 4.5, description: '20W portable speaker with deep bass, 12-hour playtime and TWS pairing.'),
    Product(id: 'e04', name: 'Power Bank 20000mAh', category: 'Electronics', brand: 'VoltEdge', price: 1899, oldPrice: 2499, rating: 4.4, description: '22.5W fast charging, two USB-A ports plus USB-C, LED battery indicator.'),
    Product(id: 'e05', name: 'USB-C Fast Charger 65W', category: 'Electronics', brand: 'VoltEdge', price: 1499, rating: 4.6, description: 'GaN charger that fast-charges phones, tablets and most USB-C laptops.'),
    Product(id: 'e06', name: 'Mechanical Keyboard RGB', category: 'Electronics', brand: 'KeyForge', price: 5499, oldPrice: 6999, rating: 4.8, description: 'Hot-swappable switches, per-key RGB, aluminium frame, USB-C and Bluetooth.'),
    Product(id: 'e07', name: 'Silent Wireless Mouse', category: 'Electronics', brand: 'KeyForge', price: 1299, rating: 4.3, description: 'Silent-click ergonomic mouse, 2.4GHz dongle, 18-month battery life.'),
    Product(id: 'e08', name: 'Aluminium Phone Stand', category: 'Electronics', brand: 'TechPro', price: 899, oldPrice: 1250, rating: 4.2, description: 'Adjustable foldable stand for phones and tablets up to 12.9 inches.'),

    // ------------------------------------------------------------------ Fashion
    Product(id: 'f01', name: "Men's Cotton T-Shirt", category: 'Fashion', brand: 'UrbanFit', price: 799, oldPrice: 1200, rating: 4.4, description: '180 GSM combed cotton, pre-shrunk, regular fit. Sizes M–XXL.'),
    Product(id: 'f02', name: 'Slim Fit Jeans', category: 'Fashion', brand: 'UrbanFit', price: 1899, oldPrice: 2600, rating: 4.5, description: 'Stretch denim slim-fit jeans with fade-resistant wash.'),
    Product(id: 'f03', name: 'Running Shoes AirFlex', category: 'Fashion', brand: 'StrideX', price: 3299, oldPrice: 4500, rating: 4.7, description: 'Lightweight mesh running shoes with cushioned EVA sole.'),
    Product(id: 'f04', name: 'Leather Wallet', category: 'Fashion', brand: 'CraftHide', price: 1199, rating: 4.6, description: 'Genuine leather bifold wallet with RFID-safe card slots.'),
    Product(id: 'f05', name: 'Aviator Sunglasses', category: 'Fashion', brand: 'SunCraft', price: 1599, oldPrice: 2200, rating: 4.3, description: 'Polarised UV400 lenses in a classic metal aviator frame.'),
    Product(id: 'f06', name: "Women's Premium Kurti", category: 'Fashion', brand: 'DeshiThreads', price: 2199, oldPrice: 3000, rating: 4.8, description: 'Hand-finished cotton kurti with embroidered neckline.'),
    Product(id: 'f07', name: 'Winter Fleece Hoodie', category: 'Fashion', brand: 'UrbanFit', price: 1799, oldPrice: 2500, rating: 4.5, description: 'Brushed fleece hoodie with kangaroo pocket and ribbed cuffs.'),

    // ------------------------------------------------------------------ Grocery
    Product(id: 'g01', name: 'Basmati Rice 5kg', category: 'Grocery', brand: 'FreshFarm', price: 720, oldPrice: 850, rating: 4.6, description: 'Aged long-grain basmati rice, sealed family pack.'),
    Product(id: 'g02', name: 'Organic Honey 500g', category: 'Grocery', brand: 'FreshFarm', price: 650, oldPrice: 800, rating: 4.8, description: 'Raw, unprocessed mustard-flower honey from Sundarbans region farms.'),
    Product(id: 'g03', name: 'Green Tea — 100 Bags', category: 'Grocery', brand: 'TeaGarden', price: 420, rating: 4.4, description: 'Sylhet garden green tea, individually wrapped tea bags.'),
    Product(id: 'g04', name: 'California Almonds 500g', category: 'Grocery', brand: 'NutHouse', price: 890, oldPrice: 1100, rating: 4.7, description: 'Premium whole almonds, resealable freshness pack.'),
    Product(id: 'g05', name: 'Extra Virgin Olive Oil 1L', category: 'Grocery', brand: 'MedGold', price: 1250, oldPrice: 1500, rating: 4.5, description: 'Cold-pressed extra virgin olive oil, imported.'),
    Product(id: 'g06', name: 'Instant Coffee 200g', category: 'Grocery', brand: 'BrewLab', price: 580, oldPrice: 700, rating: 4.3, description: 'Freeze-dried arabica instant coffee, rich crema.'),

    // ------------------------------------------------------------------ Home & Living
    Product(id: 'h01', name: 'LED Desk Lamp', category: 'Home & Living', brand: 'HomeNest', price: 1699, oldPrice: 2300, rating: 4.5, description: 'Dimmable LED lamp with 5 colour temperatures and USB charging port.'),
    Product(id: 'h02', name: 'Cotton Bedsheet — King', category: 'Home & Living', brand: 'HomeNest', price: 2499, oldPrice: 3400, rating: 4.6, description: 'King-size cotton bedsheet with two pillow covers, 300 TC.'),
    Product(id: 'h03', name: 'Non-stick Cookware Set', category: 'Home & Living', brand: 'KitchenPro', price: 3999, oldPrice: 5500, rating: 4.7, description: '5-piece granite-coated cookware set, induction friendly.'),
    Product(id: 'h04', name: 'Electric Kettle 1.8L', category: 'Home & Living', brand: 'KitchenPro', price: 1399, oldPrice: 1900, rating: 4.4, description: 'Stainless steel kettle, 1500W, auto shut-off and boil-dry protection.'),
    Product(id: 'h05', name: 'Modern Wall Clock', category: 'Home & Living', brand: 'HomeNest', price: 999, oldPrice: 1400, rating: 4.2, description: 'Silent-sweep 12-inch wall clock, minimalist Scandinavian design.'),
    Product(id: 'h06', name: 'Storage Box — Set of 3', category: 'Home & Living', brand: 'HomeNest', price: 849, oldPrice: 1200, rating: 4.3, description: 'Foldable fabric storage boxes with lids and label windows.'),

    // ------------------------------------------------------------------ Beauty
    Product(id: 'b01', name: 'Vitamin C Serum 30ml', category: 'Beauty', brand: 'GlowLab', price: 950, oldPrice: 1400, rating: 4.7, description: '15% vitamin C brightening serum with hyaluronic acid.'),
    Product(id: 'b02', name: 'Matte Lipstick Set', category: 'Beauty', brand: 'GlowLab', price: 750, oldPrice: 1100, rating: 4.4, description: 'Set of 4 long-lasting matte shades for everyday wear.'),
    Product(id: 'b03', name: 'Herbal Shampoo 340ml', category: 'Beauty', brand: 'NatureRoot', price: 480, oldPrice: 650, rating: 4.3, description: 'Sulphate-free shampoo with amla and shikakai extracts.'),
    Product(id: 'b04', name: 'Foaming Face Wash 150ml', category: 'Beauty', brand: 'GlowLab', price: 390, oldPrice: 520, rating: 4.2, description: 'Gentle daily cleanser for oily and combination skin.'),
    Product(id: 'b05', name: 'Sunscreen SPF 50 — 60ml', category: 'Beauty', brand: 'NatureRoot', price: 690, oldPrice: 950, rating: 4.6, description: 'No-white-cast gel sunscreen, PA+++, water resistant.'),
  ];
}

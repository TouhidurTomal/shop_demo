import 'package:get/get.dart';

import '../../../model/product.dart';

class HomeState {
  final categories = <String>['All'].obs;
  final selectedCategory = 'All'.obs;
  final searchQuery = ''.obs;
  final products = <Product>[].obs;
}

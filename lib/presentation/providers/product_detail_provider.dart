import 'package:flutter/foundation.dart';
import 'package:style_hub/constants/string_const.dart';
import 'package:style_hub/core/app_data.dart';
import 'package:style_hub/core/models/product_model.dart';

class ProductDetailProvider extends ChangeNotifier {
  ProductDetailProvider(String productId) : product = AppData.productById(productId) {
    selectedSize = product.sizes.contains(StringConst.sizeL) ? StringConst.sizeL : product.sizes.first;
  }

  final ProductModel product;
  late String selectedSize;
  int quantity = 1;

  void selectSize(String size) {
    selectedSize = size;
    notifyListeners();
  }

  void incrementQuantity() {
    quantity++;
    notifyListeners();
  }

  void decrementQuantity() {
    if (quantity <= 1) return;
    quantity--;
    notifyListeners();
  }
}

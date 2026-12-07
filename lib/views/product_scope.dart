import 'package:flutter/widgets.dart';

import '../controllers/product_controller.dart';

class ProductScope extends InheritedWidget {
  final ProductController controller;
  const ProductScope({
    super.key,
    required this.controller,
    required super.child,
  });

  static ProductController of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<ProductScope>()!.controller;

  @override
  bool updateShouldNotify(ProductScope oldWidget) =>
      oldWidget.controller != controller;
}

import '../models/product.dart';
import '../services/product_service.dart';

class ProductController {
  final ProductService _service;
  ProductController(this._service);

  List<Product> get products => _service.products;
  Product? findById(int id) => products.where((p) => p.id == id).firstOrNull;
}

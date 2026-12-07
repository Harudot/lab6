import '../data/products.dart';
import '../models/product.dart';

class ProductService {
  final List<Product> products = List.unmodifiable(sampleProducts);
}

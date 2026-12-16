import 'package:android1/model/product_model.dart';

abstract class ProductRepo {
  Future<void> addProduct(ProductModel model);
  Future<void> editProduct(ProductModel model);
  Future<void> deleteProduct(String id);
  Future<ProductModel> getProductById(String id);
  Future<List<ProductModel>> getAllProduct();
}

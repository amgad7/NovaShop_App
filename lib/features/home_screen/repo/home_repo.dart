import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/core/networking/dio_helper.dart';

import '../../../core/networking/api_endpoints.dart';
import '../models/ProductsModel.dart';
import '../models/categories_model.dart';

class HomeRepo {
  final DioHelper _dioHelper;
  HomeRepo(this._dioHelper);

  Future<Either<String, List<ProductsModel>>> getProducts() async {
    try {
      final response =
          await _dioHelper.getRequest(endPoint: ApiEndpoints.products);
      if (response.statusCode == 200) {
        // DummyJSON wraps products in {"products": [...]}
        final List productsJson = response.data['products'] as List;
        List<ProductsModel> productsModel = productsJson
            .map(
              (e) => ProductsModel.fromJson(e),
            )
            .toList();
        return Right(productsModel);
      } else {
        return Left("something went wrong");
      }
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, List<ProductsModel>>> searchProducts(
      String query) async {
    try {
      final response = await _dioHelper.getRequest(
          endPoint: "${ApiEndpoints.products}/search?q=$query");
      if (response.statusCode == 200) {
        final List productsJson = response.data['products'] as List;
        List<ProductsModel> productsModel =
            productsJson.map((e) => ProductsModel.fromJson(e)).toList();
        return Right(productsModel);
      } else {
        return Left("something went wrong");
      }
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, List<ProductsModel>>> getProductsCategories(
      String catName) async {
    try {
      // DummyJSON: /products/category/{slug}
      final response = await _dioHelper.getRequest(
          endPoint: "${ApiEndpoints.catProducts}/$catName");
      if (response.statusCode == 200) {
        final List productsJson = response.data['products'] as List;
        List<ProductsModel> productsModel =
            productsJson.map((json) => ProductsModel.fromJson(json)).toList();
        return Right(productsModel);
      } else {
        return Left("something went wrong");
      }
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, List<String>>> getCategories() async {
    try {
      final response =
          await _dioHelper.getRequest(endPoint: ApiEndpoints.categories);

      if (response.statusCode == 200) {
        // DummyJSON /products/category-list returns ["beauty", "fragrances", ...]
        List<String> categories = categoriesModelFromJson(response.data);
        categories.insert(0, "All");
        return Right(categories);
      } else {
        return Left("something went wrong");
      }
    } catch (e) {
      return Left(e.toString());
    }
  }
}

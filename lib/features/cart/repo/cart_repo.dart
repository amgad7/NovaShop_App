import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/core/networking/api_endpoints.dart';
import 'package:ecommerce_app/core/networking/dio_helper.dart';
import 'package:ecommerce_app/features/cart/models/cart_model.dart';
import 'package:ecommerce_app/features/home_screen/models/ProductsModel.dart';

class CartRepo {
  final DioHelper _dioHelper;
  CartRepo(this._dioHelper);

  Future<Either<String, CartsModel>> getCart(String userId) async {
    try {
      // DummyJSON: /carts/user/{userId} returns {"carts": [...]}
      final response = await _dioHelper.getRequest(
          endPoint: "${ApiEndpoints.carts}/user/$userId");
      if (response.statusCode == 200) {
        final List cartsJson = response.data['carts'] as List;
        if (cartsJson.isNotEmpty) {
          return Right(CartsModel.fromJson(cartsJson.first));
        } else {
          // Return an empty cart if no carts exist
          return Right(CartsModel(
            id: 0,
            userId: int.tryParse(userId),
            products: [],
            total: 0,
            totalProducts: 0,
            totalQuantity: 0,
          ));
        }
      } else {
        return Left("Something went wrong");
      }
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, CartsModel>> addToCart({
    required String userId,
    required ProductsModel product,
  }) async {
    try {
      // DummyJSON: POST /carts/add with {userId, products: [{id, quantity}]}
      final response = await _dioHelper.postRequest(
        endPoint: "${ApiEndpoints.carts}/add",
        data: {
          "userId": int.tryParse(userId) ?? 1,
          "products": [
            {
              "id": product.id,
              "quantity": 1,
            }
          ]
        },
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        CartsModel cartsModel = CartsModel.fromJson(response.data);
        return Right(cartsModel);
      } else {
        return Left("Something went wrong");
      }
    } catch (e) {
      return Left(e.toString());
    }
  }
}

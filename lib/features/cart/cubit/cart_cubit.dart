import 'package:bloc/bloc.dart';
import 'package:ecommerce_app/features/cart/repo/cart_repo.dart';
import 'package:meta/meta.dart';

import 'package:ecommerce_app/core/utils/storage_helper.dart';
import 'package:ecommerce_app/core/utils/service_locator.dart';
import '../../home_screen/models/ProductsModel.dart';
import '../models/cart_model.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit(this._cartRepo) : super(CartInitial());
  final CartRepo _cartRepo;

  Future<void> getCart() async {
    emit(CartLoading());
    final userIdStr = await sl<StorageHelper>().getUserId();
    final id = userIdStr ?? "1"; // fallback to "1"
    final res = await _cartRepo.getCart(id);
    res.fold(
      (l) => emit(CartError(l)),
      (r) => emit(CartLoaded(r)),
    );
  }

  Future<void> addToCart(String userId, ProductsModel product) async {
    emit(CartAddToCart());
    final res = await _cartRepo.addToCart(userId: userId, product: product);
    res.fold(
      (l) => emit(CartAddToCartError(l)),
      (r) => emit(CartAddToCartSuccess(r)),
    );
  }
}

import 'package:bloc/bloc.dart';
import 'package:ecommerce_app/features/home_screen/repo/home_repo.dart';
import 'package:meta/meta.dart';

import '../models/ProductsModel.dart';

part 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  ProductCubit(this._homeRepo) : super(ProductInitial());
  final HomeRepo _homeRepo;

  void getProducts() async {
    emit(ProductLoading());
    final response = await _homeRepo.getProducts();
    response.fold((l) => emit(ProductError(l)), (r) => emit(ProductSuccess(r)));
  }

  Future<void> getProductsCategories(String catName) async {
    emit(ProductLoading());
    final res = await _homeRepo.getProductsCategories(catName);
    res.fold(
      (l) {
        emit(ProductError(l));
      },
      (r) {
        emit(ProductSuccess(r));
      },
    );
  }

  Future<void> searchProducts(String query) async {
    emit(ProductLoading());
    final res = await _homeRepo.searchProducts(query);
    res.fold(
      (l) => emit(ProductError(l)),
      (r) => emit(ProductSuccess(r)),
    );
  }
}

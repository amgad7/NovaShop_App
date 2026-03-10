import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import 'package:ecommerce_app/core/utils/storage_helper.dart';
import 'package:ecommerce_app/core/utils/service_locator.dart';
import '../models/AddressModel.dart';
import '../repo/address_repo.dart';

part 'address_state.dart';

class AddressCubit extends Cubit<AddressState> {
  final AddressRepo _addressRepo;
  AddressCubit(this._addressRepo) : super(AddressInitial());

  Future<void> getAddress() async {
    emit(AddressLoading());
    final userIdStr = await sl<StorageHelper>().getUserId();
    final id = userIdStr ?? "1"; // fallback to "1"
    final res = await _addressRepo.getAddress(id);
    res.fold(
      (l) {
        emit(AddressError(l));
      },
      (r) {
        emit(AddressLoaded(r));
      },
    );
  }
}

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:ecommerce_app/core/networking/dio_helper.dart';
import 'package:ecommerce_app/core/utils/storage_helper.dart';
import 'package:ecommerce_app/features/auth/models/login_resoponse_model.dart';

import '../../../core/networking/api_endpoints.dart';
import '../../../core/utils/service_locator.dart';

class AuthRepo {
  final DioHelper _dioHelper;

  AuthRepo(this._dioHelper);

  Future<Either<String, LoginResponseModel>> login(
      String username, String password) async {
    try {
      final response = await _dioHelper.postRequest(
          endPoint: ApiEndpoints.login,
          data: {"username": username, "password": password});

      if (response.statusCode == 200 || response.statusCode == 201) {
        LoginResponseModel loginResponseModel =
            LoginResponseModel.fromJson(response.data);

        if (loginResponseModel.token != null) {
          await sl<StorageHelper>().saveToken(loginResponseModel.token!);

          // Save user ID for cart and address calls
          if (loginResponseModel.id != null) {
            await sl<StorageHelper>().saveUserId(loginResponseModel.id!);
          }

          return Right(loginResponseModel);
        } else {
          return const Left("token is null");
        }
      } else {
        return Left(response.toString());
      }
    } catch (e) {
      if (e is DioException) {
        return Left(e.response?.data?['message']?.toString() ??
            e.message ??
            e.toString());
      }

      return Left(e.toString());
    }
  }

  Future<Either<String, bool>> register({
    required String fullname,
    required String username,
    required String password,
  }) async {
    try {
      final response = await _dioHelper.postRequest(
        endPoint: ApiEndpoints.register,
        data: {
          "firstName": fullname.split(' ').first,
          "lastName": fullname.split(' ').length > 1
              ? fullname.split(' ').sublist(1).join(' ')
              : '',
          "username": username,
          "password": password,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return const Right(true);
      } else {
        return Left(response.toString());
      }
    } catch (e) {
      if (e is DioException) {
        return Left(e.response?.data?['message']?.toString() ??
            e.message ??
            e.toString());
      }
      return Left(e.toString());
    }
  }
}

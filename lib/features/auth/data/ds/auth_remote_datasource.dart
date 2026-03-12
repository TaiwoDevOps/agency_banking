// ignore: one_member_abstracts
import 'package:agency_banking/core/core.dart';
import 'package:agency_banking/core/core_dto/base_response.dart';
import 'package:agency_banking/core/managers/endpoints.dart';
import 'package:agency_banking/core/managers/http_mgr.dart';
import 'package:agency_banking/features/auth/data/model/user_dto.dart';

abstract class IAuthRemoteDataSource {
  Future<UserModel> login(UserDto params);
}

class AuthRemoteDataSource implements IAuthRemoteDataSource {
  AuthRemoteDataSource(this.http);
  final HttpManager http;

  @override
  Future<UserModel> login(UserDto params) async {
    try {
      final response = ResponseDto.fromMap(
        await http.post(authEndpoints.login, params.toMapLogin()),
      );
      if (response.isResultOk) {
        return UserModel.fromMap(response.data);
      }
      throw AfrServerException(response.message);
    } catch (_) {
      rethrow;
    }
  }
}

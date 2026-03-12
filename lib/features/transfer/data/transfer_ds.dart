// ignore: one_member_abstracts
import 'package:agency_banking/core/core_dto/base_response.dart';
import 'package:agency_banking/core/error/exception.dart';
import 'package:agency_banking/core/managers/endpoints.dart';
import 'package:agency_banking/core/managers/http_mgr.dart';
import 'package:agency_banking/features/transfer/transfer.dart';

abstract class ITransferRemoteDataSource {
  Future<TransferModel> postTransaction(TransferDto params);
}

class TransferRemoteDataSourceImpl implements ITransferRemoteDataSource {
  TransferRemoteDataSourceImpl(this.http);
  final HttpManager http;

  @override
  Future<TransferModel> postTransaction(TransferDto params) async {
    try {
      final response = ResponseDto.fromMap(
        await http.post(transactEndpoints.postTransact, params.toJson()),
      );
      if (response.isResultOk) {
        return TransferModel.fromJson(response.data);
      }
      throw AfrServerException(response.message);
    } catch (_) {
      rethrow;
    }
  }
}

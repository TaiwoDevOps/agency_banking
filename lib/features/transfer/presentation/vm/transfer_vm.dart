import 'package:agency_banking/core/core.dart';
import 'package:agency_banking/core/managers/base_api_method_vm.dart';
import 'package:agency_banking/features/transfer/transfer.dart';

class TransactionVm extends BaseApiMethodVm {
  TransactionVm({required PostTransactionUseCase postTransUseCase})
    : _postTransUseCase = postTransUseCase;

  final PostTransactionUseCase _postTransUseCase;

  //----------------------------------------------------------------------------
  // --- API Result States ---
  //----------------------------------------------------------------------------
  ApiResult<TransferModel> transactionRES = ApiResult<TransferModel>.idle();

  TransferDto _requestP = TransferDto.empty();
  TransferDto get requestP => _requestP;
  set requestP(TransferDto val) {
    _requestP = val;
    notifyListeners();
  }

  //----------------------------------------------------------------------------
  // --- In-Memory Recent Transfers Cache ---
  //----------------------------------------------------------------------------
  static const int _maxRecentTransfers = 5;
  final List<TransferDto> _recentTransfers = [];

  List<TransferDto> get recentTransfers => List.unmodifiable(_recentTransfers);

  void addToRecent(TransferDto dto) {
    if (dto.isEmpty) return;

    _recentTransfers.removeWhere((r) => r.accountNumber == dto.accountNumber);

    _recentTransfers.insert(0, dto);

    if (_recentTransfers.length > _maxRecentTransfers) {
      _recentTransfers.removeRange(
        _maxRecentTransfers,
        _recentTransfers.length,
      );
    }

    notifyListeners();
  }

  Future<void> postTransactionREQ() async {
    await executeApiCall<TransferModel>(
      () async => _postTransUseCase(requestP),
      (res) => transactionRES = res,
      onSuccess: (data) {
        addToRecent(_requestP);
      },
      onFailure: (f) {},
    );
  }
}

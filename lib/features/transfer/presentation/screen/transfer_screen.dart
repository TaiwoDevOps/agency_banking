import 'package:agency_banking/core/core.dart';
import 'package:agency_banking/features/home/home.dart';
import 'package:agency_banking/features/nav/presentation/routes/routes.dart';
import 'package:agency_banking/features/transfer/presentation/vm/transfer_vm.dart';
import 'package:agency_banking/features/transfer/transfer.dart';
import 'package:agency_banking/functional_util/functional_utils.dart';
import 'package:agency_banking/ui_widgets/bottom_sheet.dart';
import 'package:agency_banking/ui_widgets/ui_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class TransferScreen extends StatefulWidget {
  const TransferScreen({super.key});

  @override
  State<TransferScreen> createState() => _TransferScreenState();
}

class _TransferScreenState extends State<TransferScreen> with FormMixin {
  final TextEditingController _controller = TextEditingController();
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    if (mounted) {
      _focusNode.requestFocus();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Transfer'),
      body: Selector<HomeVm, AccountModel>(
        selector: (_, vm) => vm.selectedAccount,
        builder: (context, selectedAccount, _) {
          final data = selectedAccount;
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: Insets.dim_20),
              child: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    children: [
                      42.verticalSpace,
                      AccountCard(account: data, index: 0),
                      42.verticalSpace,
                      AppTextFormField(
                        labelText: 'Enter amount',
                        controller: _controller,
                        focusNode: _focusNode,
                        inputType: TextInputType.number,
                        hintText: 'Enter amount',
                        inputFormatters: [
                          LengthLimitingTextInputFormatter(10),
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        validator: Validators.validateAmount(minAmount: 100),
                        onChanged: (v) {},
                      ),
                      YBox(context.getHeight() / 2),
                      AppButton(
                        textTitle: 'Continue',
                        action: () {
                          validate(() {
                            BottomSheetHelper.showWithHeader(
                              context: context,
                              child: Column(
                                children: [
                                  Text(
                                    'Transaction Summary',
                                    style: context.textTheme.bodyMedium!
                                        .copyWith(
                                          color: AppColors.black,
                                          fontSize: 24.sp,
                                        ),
                                  ),
                                  24.verticalSpace,
                                  _details(
                                    context,
                                    'Account Name ',
                                    selectedAccount.name,
                                  ),
                                  _details(
                                    context,
                                    'Account Name ',
                                    selectedAccount.accountNumber,
                                  ),
                                  _details(
                                    context,
                                    'Amount ',
                                    _controller.text,
                                  ),
                                  42.verticalSpace,
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 20,
                                    ),
                                    child: AppButton(
                                      textTitle: 'Send',
                                      action: () {
                                        if (AppConfig.baseUrl.isEmpty) {
                                          final vm = context
                                              .read<TransactionVm>();
                                          vm.requestP = TransferDto.empty()
                                              .copyWith(
                                                accountNumber: selectedAccount
                                                    .accountNumber,
                                                amount: double.tryParse(
                                                  _controller.text,
                                                ),
                                                account: selectedAccount,
                                              );
                                          context.push(AppRoutes.success);
                                          BottomSheetHelper.close(context);
                                        }
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            );
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _details(BuildContext context, String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: context.textTheme.bodyMedium!.copyWith(
              color: AppColors.black,
              fontWeight: FontWeight.w500,
              fontSize: 16.sp,
            ),
          ),
          Text(
            value,
            style: context.textTheme.bodyMedium!.copyWith(
              color: AppColors.black,
              fontWeight: FontWeight.w800,
              fontSize: 16.sp,
            ),
          ),
        ],
      ),
    );
  }
}

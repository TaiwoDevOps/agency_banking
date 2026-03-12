import 'package:agency_banking/features/nav/presentation/routes/routes.dart';
import 'package:agency_banking/features/transfer/transfer.dart';
import 'package:agency_banking/functional_util/functional_utils.dart';
import 'package:agency_banking/ui_widgets/ui_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final data = context.read<TransactionVm>().requestP;
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                const Spacer(),
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: FittedBox(
                      child: Text(
                        'Transaction Successful 🎉',
                        style: context.textTheme.headlineMedium!.copyWith(
                          color: AppColors.black,
                          fontWeight: FontWeight.w800,
                          fontSize: 32.sp,
                        ),
                      ),
                    ),
                  ),
                ),
                12.verticalSpace,
                Center(
                  child: Text(
                    'Your transaction of ${data.amount} to ${data.account.name} is successful!',
                    style: context.textTheme.bodyMedium!.copyWith(
                      color: AppColors.black.withValues(alpha: .8),
                      fontWeight: FontWeight.w500,
                      fontSize: 16.sp,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const Spacer(),
                AppButton(
                  textTitle: 'Go Home',
                  action: () {
                    context.read<TransactionVm>().addToRecent(data);
                    context.go(AppRoutes.home);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

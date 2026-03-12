import 'package:agency_banking/core/core_app_utils/core_local_config.dart';
import 'package:agency_banking/core/mixins/form_mixin.dart';
import 'package:agency_banking/features/auth/data/model/user_dto.dart';
import 'package:agency_banking/features/auth/presentation/vm/auth_vm.dart';
import 'package:agency_banking/functional_util/extensions/context_extension.dart';
import 'package:agency_banking/functional_util/extensions/string.dart';
import 'package:agency_banking/functional_util/validators.dart';
import 'package:agency_banking/ui_widgets/ui_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with FormMixin {
  UserDto requestDto = UserDto.empty();
  late AuthVm vm;
  TextEditingController agentID = TextEditingController();
  TextEditingController password = TextEditingController();
  bool obscurePassword = true;

  Widget _obscurePassword(bool obscureP) {
    return Icon(
      obscureP ? PhosphorIcons.eyeSlash() : PhosphorIcons.eye(),
      color: AppColors.black,
    );
  }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {});
    super.initState();
  }

  @override
  void dispose() {
    agentID.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    vm = context.watch<AuthVm>();
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Login',
        textStyle: context.textTheme.titleMedium!.copyWith(
          color: AppColors.black,
          fontSize: Insets.dim_22,
          fontWeight: FontWeight.w600,
        ),
        showLeading: false,
        onLeadingPressed: () {},
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: Insets.dim_24,
          vertical: Insets.dim_24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppButton(
              textTitle: 'Sign in',
              deActivate: agentID.text.isEmpty || password.text.isEmpty,
              action: () {
                validate(() async {
                  await vm.login(context);
                });
              },
            ),
            const YBox(Insets.dim_40),
            AppEnvManager.instance.getEnvironment().fold(
              ifDevelopment: _showEnvName,
            ),
            const YBox(Insets.dim_22),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Form(
                    key: formKey,
                    autovalidateMode: autoValidateMode,
                    child: Padding(
                      padding: EdgeInsets.all(Insets.dim_20.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            'Welcome',
                            style: context.textTheme.headlineLarge!.copyWith(
                              color: AppColors.black,
                            ),
                          ),
                          Text(
                            'Securely continue with your Agent ID and password.',
                            style: context.textTheme.bodySmall!.copyWith(
                              fontSize: Insets.dim_16.sp,
                              color: AppColors.black,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          const YBox(Insets.dim_16),
                          AppTextFormField(
                            labelText: 'Enter Agent ID',
                            hintText: 'Enter your Agent ID ',
                            controller: agentID,
                            validator: (value) =>
                                Validators.validateString()(value),
                            onChanged: (input) {
                              if (input.isNotEmpty) {
                                requestDto = requestDto.copyWith(
                                  agentId: input,
                                );
                                setState(() {});
                              }
                            },
                          ),
                          const YBox(Insets.dim_34),
                          AppTextFormField(
                            labelText: 'Enter password',
                            hintText: 'Enter your password ',
                            controller: password,
                            validator: (password) =>
                                Validators.validatePassword()(password),
                            suffixIcon: _obscurePassword(obscurePassword).onTap(
                              () => setState(
                                () => obscurePassword = !obscurePassword,
                              ),
                            ),
                            onChanged: (input) {
                              if (input.isNotEmpty) {
                                requestDto = requestDto.copyWith(
                                  password: input,
                                );
                                setState(() {});
                              }
                            },
                            obscureText: obscurePassword,
                          ),
                          const YBox(Insets.dim_48),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _showEnvName(String env) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.red,
        borderRadius: Corners.smBorder,
      ),
      padding: const EdgeInsets.symmetric(horizontal: Insets.dim_8),
      child: FittedBox(
        child: Text(
          'This is ${env.capitalize()} build',
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontStyle: FontStyle.italic,
          ),
        ),
      ),
    );
  }
}

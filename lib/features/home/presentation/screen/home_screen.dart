import 'package:agency_banking/core/core.dart';
import 'package:agency_banking/features/home/home.dart';
import 'package:agency_banking/features/nav/presentation/routes/routes.dart';
import 'package:agency_banking/features/transfer/transfer.dart';
import 'package:agency_banking/functional_util/functional_utils.dart';
import 'package:agency_banking/ui_widgets/ui_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  final ScrollController _scrollController = ScrollController();

  late AnimationController _searchBarAnim;
  late AnimationController _overlayAnim;
  late AnimationController _greetingAnim;
  late AnimationController _errorAnim;

  late Animation<double> _searchBarSlide;
  late Animation<double> _overlayFade;
  late Animation<double> _greetingFade;
  late Animation<double> _greetingSlide;
  late Animation<double> _errorShake;

  bool _isSearchFocused = false;
  bool _wasShaking = false;

  @override
  void initState() {
    super.initState();

    _searchBarAnim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _overlayAnim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );
    _greetingAnim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _errorAnim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _searchBarSlide = CurvedAnimation(
      parent: _searchBarAnim,
      curve: Curves.easeInOutCubic,
    );

    _overlayFade = CurvedAnimation(parent: _overlayAnim, curve: Curves.easeOut);

    _greetingFade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _greetingAnim, curve: const Interval(0, 0.6)),
    );

    _greetingSlide = Tween<double>(begin: 30, end: 0).animate(
      CurvedAnimation(parent: _greetingAnim, curve: Curves.easeOutCubic),
    );

    _errorShake = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _errorAnim, curve: Curves.elasticOut));

    _greetingAnim.forward();

    _focusNode.addListener(_onFocusChanged);
  }

  void _onFocusChanged() {
    if (_focusNode.hasFocus && !_isSearchFocused) {
      setState(() => _isSearchFocused = true);
      _searchBarAnim.forward();
      _overlayAnim.forward();
    } else if (!_focusNode.hasFocus) {
      final provider = context.read<HomeVm>();
      if (!provider.hasResults && provider.state != ApiStatus.noResults) {
        _collapse();
      }
    }
  }

  void _collapse() {
    setState(() => _isSearchFocused = false);
    _searchBarAnim.reverse();
    _overlayAnim.reverse();
    context.read<HomeVm>().clearSearch();
    _controller.clear();
  }

  void _onSearchChanged(String value) {
    context.read<HomeVm>().onSearchChanged(value);
  }

  void _triggerErrorShake() {
    if (!_wasShaking) {
      _wasShaking = true;
      _errorAnim.forward(from: 0).then((_) {
        _wasShaking = false;
        _errorAnim.reset();
      });
      HapticFeedback.mediumImpact();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    _scrollController.dispose();
    _searchBarAnim.dispose();
    _overlayAnim.dispose();
    _greetingAnim.dispose();
    _errorAnim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeVm>(
      builder: (context, vm, _) {
        if (vm.state == ApiStatus.noResults && !_wasShaking) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            _triggerErrorShake();
          });
        }

        return Scaffold(
          backgroundColor: _isSearchFocused
              ? AppColors.black.withValues(alpha: .5)
              : AppColors.scaffold,
          body: Stack(
            children: [
              if (_isSearchFocused)
                AnimatedBuilder(
                  animation: _overlayFade,
                  builder: (context, _) => GestureDetector(
                    onTap: () {
                      _focusNode.unfocus();
                      _collapse();
                    },
                    child: Container(
                      color: Colors.black.withValues(
                        alpha: _overlayFade.value * 0.45,
                      ),
                    ),
                  ),
                ),
              SafeArea(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AnimatedBuilder(
                      animation: _searchBarSlide,
                      builder: (_, _) {
                        final collapsed = _searchBarSlide.value;
                        return SizedBox(
                          height: (1 - collapsed) * 120,
                          child: Opacity(
                            opacity: (1 - collapsed).clamp(0.0, 1.0),
                            child: SingleChildScrollView(
                              physics: const NeverScrollableScrollPhysics(),
                              child: _buildHeader(),
                            ),
                          ),
                        );
                      },
                    ),

                    Expanded(child: _buildSearchSection(context, vm)),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHeader() {
    return AnimatedBuilder(
      animation: _greetingAnim,
      builder: (_, _) => Opacity(
        opacity: _greetingFade.value,
        child: Transform.translate(
          offset: Offset(0, _greetingSlide.value),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Agent Portal - (${context.currentUser.agentName})',
                          style: context.textTheme.bodyMedium!.copyWith(
                            fontSize: 16.sp,
                          ),
                        ),
                        Text(
                          'Find Customer',
                          style: context.textTheme.bodyMedium!.copyWith(
                            fontSize: 32.sp,
                            color: AppColors.appPrimaryColor,
                            fontWeight: FontWeight.w600,
                            letterSpacing: -.1,
                          ),
                        ),
                      ],
                    ),
                    _buildAgentBadge(),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAgentBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        color: AppColors.black,
        border: Border.all(color: AppColors.white),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.white,
            ),
          ),
          const SizedBox(width: 6),
          const Text(
            'Online',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchSection(BuildContext context, HomeVm provider) {
    return AnimatedBuilder(
      animation: _searchBarSlide,
      builder: (_, _) {
        return Column(
          children: [
            SafeArea(
              bottom: false,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: _buildSearchBar(provider),
              ),
            ),
            Expanded(child: _buildResultsArea(provider)),
          ],
        );
      },
    );
  }

  Widget _buildSearchBar(HomeVm provider) {
    return AnimatedBuilder(
      animation: _errorShake,
      builder: (_, child) {
        final shake = _errorShake.value;
        final offset = shake > 0
            ? (shake * 8 * (shake < 0.5 ? 1 : -1) * (1 - shake))
            : 0.0;

        return Transform.translate(offset: Offset(offset, 0), child: child);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: AppColors.appPrimaryColor.withValues(alpha: .2),
              blurRadius: 24,
              offset: const Offset(0, 6),
            ),
            BoxShadow(
              color: Colors.black.withValues(alpha: .08),
              blurRadius: 12,
              offset: const Offset(0, 2),
            ),
          ],
          border: Border.all(
            color: _isSearchFocused
                ? Colors.transparent
                : AppColors.black.withValues(alpha: .05),
          ),
        ),
        child: AppTextFormField(
          controller: _controller,
          focusNode: _focusNode,
          inputType: TextInputType.number,
          hintText: 'Enter account number',
          inputFormatters: [
            LengthLimitingTextInputFormatter(10),
            FilteringTextInputFormatter.digitsOnly,
          ],
          decoration: _isSearchFocused ? InputDecoration() : null,
          onChanged: _onSearchChanged,
        ),
      ),
    );
  }

  Widget _buildResultsArea(HomeVm provider) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      switchInCurve: Curves.easeOutCubic,
      switchOutCurve: Curves.easeIn,
      transitionBuilder: (child, animation) {
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.05),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          ),
        );
      },
      child: _buildResultsContent(provider),
    );
  }

  Widget _buildResultsContent(HomeVm provider) {
    switch (provider.state) {
      case ApiStatus.idle:
        return _isSearchFocused
            ? _buildIdleHint(key: const ValueKey('hint'))
            : const SizedBox(key: ValueKey('idle'));

      case ApiStatus.loading:
        return Padding(
          key: const ValueKey('loading'),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: ShimmerList(itemCount: 24),
        );

      case ApiStatus.success:
        return _buildSuccessList(
          provider,
          key: ValueKey('success_${provider.results.length}'),
        );

      case ApiStatus.noResults:
        return _buildNoResults(
          provider.errorMessage,
          key: const ValueKey('no_results'),
        );

      case ApiStatus.error:
        return _buildErrorState(
          provider.errorMessage,
          key: const ValueKey('error'),
        );
    }
  }

  Widget _buildIdleHint({Key? key}) {
    final recent = context.watch<TransactionVm>().recentTransfers;
    final hasRecent = recent.isNotEmpty;

    return Padding(
      key: key,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Quick Access',
                style: context.textTheme.bodyMedium!.copyWith(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.4,
                  color: AppColors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (hasRecent)
            ...recent.map(
              (dto) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _buildRecentTile(dto),
              ),
            )
          else
            _buildRecentEmptyState(),
        ],
      ),
    );
  }

  Widget _buildRecentTile(TransferDto dto) {
    final displayName = dto.account.name.isNotEmpty
        ? dto.account.name
        : dto.accountNumber;

    return GestureDetector(
      onTap: () {
        _controller.text = dto.accountNumber;
        _controller.selection = TextSelection.collapsed(
          offset: dto.accountNumber.length,
        );
        _onSearchChanged(dto.accountNumber);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.black.withValues(alpha: .3),
          border: Border.all(color: Colors.black.withValues(alpha: .05)),
        ),
        child: Row(
          children: [
            Icon(
              Icons.person_outline_rounded,
              size: 18.sp,
              color: AppColors.white,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                displayName,
                style: context.textTheme.bodyMedium!.copyWith(
                  fontSize: 14.sp,
                  color: AppColors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Text(
              dto.accountNumber,
              style: context.textTheme.bodyMedium!.copyWith(
                fontSize: 14.sp,
                color: AppColors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentEmptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.black.withValues(alpha: .2),
        border: Border.all(color: Colors.white.withValues(alpha: .08)),
      ),
      child: Column(
        children: [
          Icon(
            Icons.history_rounded,
            size: 28.sp,
            color: AppColors.white.withValues(alpha: .35),
          ),
          const SizedBox(height: 8),
          Text(
            'Recent will appear here',
            style: context.textTheme.bodyMedium!.copyWith(
              fontSize: 13.sp,
              color: AppColors.white.withValues(alpha: .45),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSuccessList(HomeVm provider, {Key? key}) {
    return SingleChildScrollView(
      key: key,
      controller: _scrollController,
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(
              '${provider.results.length} result${provider.results.length == 1 ? '' : 's'} found',
              style: context.textTheme.bodyMedium!.copyWith(
                color: AppColors.white,
                fontWeight: FontWeight.w600,
                fontSize: 16.sp,
              ),
            ),
          ),
          ...provider.results.asMap().entries.map(
            (e) => AccountCard(
              account: e.value,
              index: e.key,
              onTap: () {
                HapticFeedback.selectionClick();
                context.read<HomeVm>().selectedAccount = e.value;
                _collapse();
                context.push(AppRoutes.transaction);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNoResults(String message, {Key? key}) {
    return Center(
      key: key,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.colorFromHex('FF6B6B').withValues(alpha: .1),
              ),
              child: const Icon(
                Icons.search_off_rounded,
                color: Color(0xFFFF6B6B),
                size: 32,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'No Account Found',
              style: context.textTheme.bodyMedium!.copyWith(
                fontSize: 16.sp,
                color: AppColors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: context.textTheme.bodyMedium!.copyWith(
                fontSize: 14.sp,
                color: AppColors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 24),
            AppButton(
              action: () {
                _controller.clear();
                _onSearchChanged('');
                _focusNode.requestFocus();
              },
              textTitle: 'Try Again',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorState(String message, {Key? key}) {
    return Center(
      key: key,
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline_rounded,
              color: AppColors.colorFromHex('FFB347').withValues(alpha: .5),
              size: 48,
            ),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: context.textTheme.bodyMedium!.copyWith(
                fontSize: 14.sp,
                color: AppColors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

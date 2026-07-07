import 'package:convertiq/core/constants/app_constants.dart';
import 'package:convertiq/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

/// Standard scaffold wrapper with optional app bar and safe area handling.
class AppScaffold extends StatelessWidget {
  const AppScaffold({
    super.key,
    required this.body,
    this.title,
    this.titleWidget,
    this.actions,
    this.floatingActionButton,
    this.bottomNavigationBar,
    this.showBackButton = false,
    this.centerTitle = true,
    this.padding = true,
    this.useBrandHeader = false,
  });

  final Widget body;
  final String? title;
  final Widget? titleWidget;
  final List<Widget>? actions;
  final Widget? floatingActionButton;
  final Widget? bottomNavigationBar;
  final bool showBackButton;
  final bool centerTitle;
  final bool padding;
  final bool useBrandHeader;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hasTitle = title != null || titleWidget != null;

    return Scaffold(
      extendBodyBehindAppBar: useBrandHeader,
      appBar: hasTitle
          ? AppBar(
              title: titleWidget ??
                  Text(
                    title!,
                    style: useBrandHeader
                        ? theme.textTheme.titleLarge?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          )
                        : null,
                  ),
              centerTitle: centerTitle,
              actions: actions,
              automaticallyImplyLeading: showBackButton,
              backgroundColor: useBrandHeader ? Colors.transparent : null,
              foregroundColor: useBrandHeader ? Colors.white : null,
              elevation: useBrandHeader ? 0 : null,
              flexibleSpace: useBrandHeader
                  ? Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            AppColors.primary,
                            AppColors.secondary,
                          ],
                        ),
                      ),
                    )
                  : null,
            )
          : null,
      body: SafeArea(
        child: padding
            ? Padding(
                padding: const EdgeInsets.all(AppConstants.defaultPadding),
                child: body,
              )
            : body,
      ),
      floatingActionButton: floatingActionButton,
      bottomNavigationBar: bottomNavigationBar,
    );
  }
}

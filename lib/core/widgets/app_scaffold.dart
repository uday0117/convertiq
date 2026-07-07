import 'package:convertiq/core/constants/app_constants.dart';
import 'package:flutter/material.dart';

/// Standard scaffold wrapper with optional app bar and safe area handling.
class AppScaffold extends StatelessWidget {
  const AppScaffold({
    super.key,
    required this.body,
    this.title,
    this.actions,
    this.floatingActionButton,
    this.bottomNavigationBar,
    this.showBackButton = false,
    this.centerTitle = true,
    this.padding = true,
  });

  final Widget body;
  final String? title;
  final List<Widget>? actions;
  final Widget? floatingActionButton;
  final Widget? bottomNavigationBar;
  final bool showBackButton;
  final bool centerTitle;
  final bool padding;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: title != null
          ? AppBar(
              title: Text(title!),
              centerTitle: centerTitle,
              actions: actions,
              automaticallyImplyLeading: showBackButton,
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

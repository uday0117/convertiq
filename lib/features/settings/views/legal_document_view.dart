import 'package:convertiq/core/constants/settings_constants.dart';
import 'package:convertiq/core/widgets/app_card.dart';
import 'package:convertiq/core/widgets/app_scaffold.dart';
import 'package:flutter/material.dart';

/// Scrollable legal document screen.
class LegalDocumentView extends StatelessWidget {
  const LegalDocumentView({
    super.key,
    required this.title,
    required this.body,
  });

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppScaffold(
      title: title,
      showBackButton: true,
      body: SingleChildScrollView(
        child: AppCard(
          child: Text(
            body.trim(),
            style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
          ),
        ),
      ),
    );
  }
}

/// Privacy policy screen.
class PrivacyPolicyView extends StatelessWidget {
  const PrivacyPolicyView({super.key});

  @override
  Widget build(BuildContext context) {
    return const LegalDocumentView(
      title: SettingsConstants.privacyPolicyTitle,
      body: SettingsConstants.privacyPolicyBody,
    );
  }
}

/// Terms of service screen.
class TermsOfServiceView extends StatelessWidget {
  const TermsOfServiceView({super.key});

  @override
  Widget build(BuildContext context) {
    return const LegalDocumentView(
      title: SettingsConstants.termsTitle,
      body: SettingsConstants.termsBody,
    );
  }
}

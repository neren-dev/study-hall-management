import 'package:study_hall_management/features/auth/login/widgets/theme.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:study_hall_management/features/shared/logic/constants/terms_and_privacy_url.dart';
import 'package:study_hall_management/features/shared/logic/services/url_opener.dart';

class TermsText extends StatelessWidget {
  const TermsText({super.key});

  void _openTerms() {
    openUrl(TermsAndPrivacyUrl.termsUrl);
  }

  void _openPrivacy() {
    openUrl(TermsAndPrivacyUrl.privacyUrl);
  }

  @override
  Widget build(BuildContext context) {
    final linkStyle = LoginTheme.termsLinkTextStyle(context);

    return Text.rich(
      TextSpan(
        text: 'By continuing, you agree to our ',
        children: [
          TextSpan(
            text: 'Terms & Conditions',
            style: linkStyle,
            // ⚠️ TapGestureRecognizer is created inline here.
            // This is safe because the widget is short-lived and stateless,
            // but avoid this pattern in long-lived or frequently rebuilding widgets
            // as it can lead to memory leaks (recognizers should be disposed).
            recognizer: TapGestureRecognizer()..onTap = _openTerms,
          ),
          const TextSpan(text: ' and '),
          TextSpan(
            text: 'Privacy Policy',
            style: linkStyle,
            recognizer: TapGestureRecognizer()..onTap = _openPrivacy,
          ),
          const TextSpan(text: '.'),
        ],
      ),
      textAlign: TextAlign.center,
    );
  }
}

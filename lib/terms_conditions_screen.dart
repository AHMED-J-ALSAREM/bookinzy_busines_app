import 'package:bookinzy/config/app_config.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:easy_localization/easy_localization.dart';

class TermsConditionsScreen extends StatefulWidget {
  const TermsConditionsScreen({super.key});

  @override
  State<TermsConditionsScreen> createState() => _TermsConditionsScreenState();
}

class _TermsConditionsScreenState extends State<TermsConditionsScreen> {
  late final WebViewController controller;
  bool isLoading = true;
  bool _urlLoaded = false;

  @override
  void initState() {
    super.initState();

    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (String url) {
            setState(() {
              isLoading = true;
            });
          },
          onPageFinished: (String url) {
            setState(() {
              isLoading = false;
            });
          },
          onWebResourceError: (WebResourceError error) {
            setState(() {
              isLoading = false;
            });
          },
        ),
      );
  }

  void _loadUrl(BuildContext context) {
    if (_urlLoaded) return;
    _urlLoaded = true;

    // تحديد الرابط حسب اللغة
    final String url = context.locale.languageCode == 'ar'
        ? 'https://bookinzy.com/ar/terms-conditions-ar/'
        : 'https://bookinzy.com/terms-conditions/';

    controller.loadRequest(Uri.parse(url));
  }

  @override
  Widget build(BuildContext context) {
    // تحميل الرابط عند أول build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadUrl(context);
    });

    return Scaffold(
      backgroundColor: getBackgroundColor(context),
      appBar: AppBar(
        title: Text(
          'termsAndConditions'.tr(),
          style: appFont(context,
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: getTextColor(context)),
        ),
        backgroundColor: getCardColor(context),
        elevation: 0,
        iconTheme: IconThemeData(color: getIconColor(context)),
      ),
      body: Stack(
        children: [
          WebViewWidget(controller: controller),
          if (isLoading)
            Center(
              child: CircularProgressIndicator(
                color: primaryColor,
              ),
            ),
        ],
      ),
    );
  }
}

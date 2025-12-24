import 'dart:io';

import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/widgets/back_button.dart';
import 'package:flutter/material.dart';
import 'package:webview_cookie_manager/webview_cookie_manager.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebViewBookinzy extends StatefulWidget {

  String title;

   WebViewBookinzy({super.key,required this.title});

  @override
  _WebViewBookinzyState createState() => _WebViewBookinzyState();
}

class _WebViewBookinzyState extends State<WebViewBookinzy> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  TextEditingController searchController = TextEditingController();
  TextEditingController websiteController = TextEditingController();

  final int _currentIndex = 0;

  WebViewController? _controller;

  final cookieManager = WebviewCookieManager();
  final String targetUrl = 'https://beta.bookinzy.com/wp-admin/admin.php?page=Bookinzy&module=appointments';

  final cookies = [
    Cookie('wordpress_logged_in_6a4569444f01a3c09aaca76dc4bf12a3', 'tooky-10%7C1746442469%7CfPLZzRvGCz29UxvMtb923WHjwNxR78WvMVbF8gwVNFG%7C4f81879bd1c5ade67a242787c180e2b75b231b63b9a80e92c73474bc2fb11633')
      ..domain = 'beta.bookinzy.com'
      ..path = '/',
    Cookie('wordpress_sec_6a4569444f01a3c09aaca76dc4bf12a3', 'tooky-10%7C1746442469%7CfPLZzRvGCz29UxvMtb923WHjwNxR78WvMVbF8gwVNFG%7C71e45382e07301654e6ed743250d3821ea8ca1c6fe7a06d629ff9fc35debb3b9')
      ..domain = 'beta.bookinzy.com'
      ..path = '/',
  ];

  Future<void> setupWebView() async {
    await cookieManager.setCookies(cookies);

    _controller = WebViewController()
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            // Update loading bar.
          },
          onPageStarted: (String url) {},
          onPageFinished: (String url) {},
          onHttpError: (HttpResponseError error) {},
          onWebResourceError: (WebResourceError error) {},
          onNavigationRequest: (NavigationRequest request) {
            if (request.url.startsWith('https://www.youtube.com/')) {
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(targetUrl));

    _controller?.setNavigationDelegate(NavigationDelegate(
      onPageStarted: (url) async {
        if (Platform.isAndroid) {
          await _controller?.runJavaScript("""
        try {
          var meta = document.createElement('meta');
          meta.httpEquiv = 'Content-Security-Policy';
          meta.content = 'upgrade-insecure-requests';
          document.getElementsByTagName('head')[0].appendChild(meta);
        } catch(e) {}
      """);
        }
      },
    ));

    setState(() {});
  }

  @override
  void initState() {
    setupWebView();
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: evenLightPurple,
      body: Column(
        children: [
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(
                  height: 40,
                ),
                Stack(
                  children: [
                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: BackGoButton(context: context,),
                    ),

                    Align(
                      alignment: const AlignmentDirectional(-1.00, 0.00),
                      child: GestureDetector(
                        onTap: () {},
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 10, horizontal: 50),
                          child: Text(
                            widget.title,
                            style: TextStyle(fontFamily: "ReadexPro",
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                                color: textDarkBlue),
                          ),
                        ),
                      ),
                    ),

                  ],
                ),
                const Divider(),
                Expanded(
                  child:  _controller == null
                      ? Center(child: CircularProgressIndicator())
                      : WebViewWidget(controller: _controller!),
                ),
                SizedBox(
                  height: 10,
                ),
              ],
            ),
          ),
          Container(
              color: Colors.white,
              child: Divider(
                height: 2,
              )),
        ],
      ),
    );
  }


}

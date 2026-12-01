import 'package:egmfoundation/constants/constant_color.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../screens/profile_screen/profile_screen.dart';

class CommonWebView extends StatefulWidget {
  final WebViewDataModel webViewData;
  const CommonWebView({super.key, required this.webViewData});

  @override
  State<CommonWebView> createState() => _CommonWebViewState();
}

class _CommonWebViewState extends State<CommonWebView> {
    late WebViewController _controller;
   late int? progressLoad = 0;
    void loadWebView() {
      String url = widget.webViewData.webUrl;

      // Check if the URL has a scheme, if not, add "https://"
      // if (!url.startsWith(RegExp(r'^https?://'))) {
      //   url = 'https://$url';
      // }
      _controller.loadRequest(Uri.parse(url));
    }

    @override
    void initState() {
      super.initState();

      const PlatformWebViewControllerCreationParams params = PlatformWebViewControllerCreationParams();
      _controller = WebViewController.fromPlatformCreationParams(params);

      _controller
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..setNavigationDelegate(
          NavigationDelegate(
            onProgress: (int progress) {
              debugPrint('WebView is loading (progress: $progress%)');
             setState(() {
               progressLoad = progress;
             });
            },
            onPageStarted: (String url) {
              debugPrint('Page started loading: $url');
            },
            onPageFinished: (String url) {
              debugPrint('Page finished loading: $url');
            },
            onWebResourceError: (WebResourceError error) {},
            onNavigationRequest: (NavigationRequest request) {
              return NavigationDecision.navigate;
            },
          ),
        )
        ..addJavaScriptChannel(
          'Toaster',
          onMessageReceived: (JavaScriptMessage message) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(message.message)),
            );
          },
        );

      loadWebView();
    }

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        backgroundColor: whiteFFFFFFColor,
        appBar: AppBar(
          title: Text(widget.webViewData.title),
        ),
        body:
        progressLoad == 100 ?
        WebViewWidget(controller: _controller) : const Scaffold(
          body: Center(child: CircularProgressIndicator(),),
        ),
      );
    }

}
